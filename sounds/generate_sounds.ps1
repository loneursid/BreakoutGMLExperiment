# generate_sounds.ps1
# Generates all Breakout sound .wav files using pure sine wave synthesis
# Run with: powershell -ExecutionPolicy Bypass -File generate_sounds.ps1

$SAMPLE_RATE = 44100

function Generate-Sine {
    param(
        [double]$FreqStart,
        [double]$FreqEnd,
        [int]$DurationMs,
        [bool]$Decay = $false
    )
    $n = [int]($SAMPLE_RATE * $DurationMs / 1000)
    $samples = New-Object 'System.Int16[]' $n
    for ($i = 0; $i -lt $n; $i++) {
        $t = $i / $SAMPLE_RATE
        $freq = $FreqStart + ($FreqEnd - $FreqStart) * ($i / $n)
        $amplitude = 0.5
        if ($Decay) {
            $amplitude *= [Math]::Max(0.0, 1.0 - ($i / $n))
        }
        $sample = $amplitude * [Math]::Sin(2 * [Math]::PI * $freq * $t)
        $samples[$i] = [System.Int16]([int]($sample * 32767))
    }
    return ,$samples
}

function Write-Wav {
    param(
        [string]$Path,
        [System.Int16[]]$Samples,
        [int]$SampleRate = 44100
    )
    $numSamples = $Samples.Length
    $byteRate   = $SampleRate * 2
    $dataSize   = $numSamples * 2
    $chunkSize  = 36 + $dataSize

    $stream = [System.IO.File]::OpenWrite($Path)
    $writer = New-Object System.IO.BinaryWriter($stream)

    # RIFF header
    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("RIFF"))
    $writer.Write([System.Int32]$chunkSize)
    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("WAVE"))

    # fmt chunk
    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("fmt "))
    $writer.Write([System.Int32]16)
    $writer.Write([System.Int16]1)          # PCM
    $writer.Write([System.Int16]1)          # mono
    $writer.Write([System.Int32]$SampleRate)
    $writer.Write([System.Int32]$byteRate)
    $writer.Write([System.Int16]2)          # block align
    $writer.Write([System.Int16]16)         # bits per sample

    # data chunk
    $writer.Write([System.Text.Encoding]::ASCII.GetBytes("data"))
    $writer.Write([System.Int32]$dataSize)
    foreach ($s in $Samples) {
        $writer.Write([System.Int16]$s)
    }

    $writer.Close()
    $stream.Close()
    Write-Host "Generated $Path"
}

$dir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Wav "$dir\snd_paddle_hit.wav" (Generate-Sine 180  180  80)
Write-Wav "$dir\snd_wall_hit.wav"   (Generate-Sine 440  440  60)
Write-Wav "$dir\snd_brick_hit.wav"  (Generate-Sine 600  600  50 $true)
Write-Wav "$dir\snd_ball_lost.wav"  (Generate-Sine 90   90   120)
Write-Wav "$dir\snd_win.wav"        (Generate-Sine 523  1047 400)
