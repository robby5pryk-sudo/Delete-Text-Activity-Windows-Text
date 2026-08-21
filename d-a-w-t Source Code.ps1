Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

$bgColor      = [System.Drawing.Color]::FromArgb(15, 15, 20)
$panelColor   = [System.Drawing.Color]::FromArgb(23, 23, 30)
$cardColor    = [System.Drawing.Color]::FromArgb(30, 30, 40)
$textColor    = [System.Drawing.Color]::FromArgb(245, 245, 250)
$mutedColor   = [System.Drawing.Color]::FromArgb(150, 150, 165)
$accentColor  = [System.Drawing.Color]::FromArgb(95, 105, 240)
$hoverColor   = [System.Drawing.Color]::FromArgb(115, 125, 255)
$successColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
$errorColor   = [System.Drawing.Color]::FromArgb(230, 80, 80)

$currentLanguage = "ID"

function Set-RoundedRegion {
    param(
        [System.Windows.Forms.Control]$Control,
        [int]$Radius = 20
    )

    if ($Control.Width -le 0 -or $Control.Height -le 0) {
        return
    }

    $path = New-Object System.Drawing.Drawing2D.GraphicsPath

    $rect = New-Object System.Drawing.Rectangle(
        0,
        0,
        $Control.Width,
        $Control.Height
    )

    $diameter = $Radius * 2

    if ($diameter -gt $rect.Width) {
        $diameter = $rect.Width
    }

    if ($diameter -gt $rect.Height) {
        $diameter = $rect.Height
    }

    $path.AddArc(
        $rect.X,
        $rect.Y,
        $diameter,
        $diameter,
        180,
        90
    )

    $path.AddArc(
        $rect.Right - $diameter,
        $rect.Y,
        $diameter,
        $diameter,
        270,
        90
    )

    $path.AddArc(
        $rect.Right - $diameter,
        $rect.Bottom - $diameter,
        $diameter,
        $diameter,
        0,
        90
    )

    $path.AddArc(
        $rect.X,
        $rect.Bottom - $diameter,
        $diameter,
        $diameter,
        90,
        90
    )

    $path.CloseFigure()

    $Control.Region = New-Object System.Drawing.Region($path)

    $path.Dispose()
}

$form = New-Object System.Windows.Forms.Form
$form.Text = "PowerShell Studio"
$form.Size = New-Object System.Drawing.Size(760, 560)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "None"
$form.BackColor = $bgColor
$form.ShowInTaskbar = $true

$border = New-Object System.Windows.Forms.Panel
$border.Dock = "Fill"
$border.BackColor = $accentColor
$form.Controls.Add($border)

$mainPanel = New-Object System.Windows.Forms.Panel
$mainPanel.Location = New-Object System.Drawing.Point(2, 2)
$mainPanel.Size = New-Object System.Drawing.Size(756, 556)
$mainPanel.BackColor = $bgColor
$border.Controls.Add($mainPanel)

$form.Add_Shown({
    Set-RoundedRegion $border 24
})

$script:dragging = $false
$script:mouseX = 0
$script:mouseY = 0

$mainPanel.Add_MouseDown({
    if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
        $script:dragging = $true
        $script:mouseX = $_.X
        $script:mouseY = $_.Y
    }
})

$mainPanel.Add_MouseMove({
    if ($script:dragging) {
        $screenPosition = $form.PointToScreen(
            [System.Drawing.Point]::new($_.X, $_.Y)
        )

        $form.Location = New-Object System.Drawing.Point(
            ($screenPosition.X - $script:mouseX),
            ($screenPosition.Y - $script:mouseY)
        )
    }
})

$mainPanel.Add_MouseUp({
    $script:dragging = $false
})

$closeButton = New-Object System.Windows.Forms.Label
$closeButton.Text = "×"
$closeButton.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    20
)
$closeButton.ForeColor = $mutedColor
$closeButton.TextAlign = "MiddleCenter"
$closeButton.Location = New-Object System.Drawing.Point(705, 10)
$closeButton.Size = New-Object System.Drawing.Size(40, 40)
$closeButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$closeButton.Add_MouseEnter({
    $closeButton.ForeColor = [System.Drawing.Color]::White
})

$closeButton.Add_MouseLeave({
    $closeButton.ForeColor = $mutedColor
})

$closeButton.Add_Click({
    $form.Close()
})

$mainPanel.Controls.Add($closeButton)

$minButton = New-Object System.Windows.Forms.Label
$minButton.Text = "—"
$minButton.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    15
)
$minButton.ForeColor = $mutedColor
$minButton.TextAlign = "MiddleCenter"
$minButton.Location = New-Object System.Drawing.Point(665, 10)
$minButton.Size = New-Object System.Drawing.Size(40, 40)
$minButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$minButton.Add_MouseEnter({
    $minButton.ForeColor = [System.Drawing.Color]::White
})

$minButton.Add_MouseLeave({
    $minButton.ForeColor = $mutedColor
})

$minButton.Add_Click({
    $form.WindowState = [System.Windows.Forms.FormWindowState]::Minimized
})

$mainPanel.Controls.Add($minButton)

$title = New-Object System.Windows.Forms.Label
$title.Text = "Delete Active Windows Text"
$title.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    26,
    [System.Drawing.FontStyle]::Bold
)
$title.ForeColor = $textColor
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(45, 40)

$mainPanel.Controls.Add($title)

$subtitle = New-Object System.Windows.Forms.Label
$subtitle.Text = ""
$subtitle.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    10
)
$subtitle.ForeColor = $mutedColor
$subtitle.AutoSize = $true
$subtitle.Location = New-Object System.Drawing.Point(48, 82)

$mainPanel.Controls.Add($subtitle)

$langLabel = New-Object System.Windows.Forms.Label
$langLabel.Text = "Language"
$langLabel.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    9
)
$langLabel.ForeColor = $mutedColor
$langLabel.AutoSize = $true
$langLabel.Location = New-Object System.Drawing.Point(555, 55)

$mainPanel.Controls.Add($langLabel)

$idButton = New-Object System.Windows.Forms.Button
$idButton.Text = "ID"
$idButton.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    9
)
$idButton.ForeColor = $textColor
$idButton.BackColor = $accentColor
$idButton.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$idButton.FlatAppearance.BorderSize = 0
$idButton.Location = New-Object System.Drawing.Point(595, 75)
$idButton.Size = New-Object System.Drawing.Size(48, 30)
$idButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$mainPanel.Controls.Add($idButton)

$enButton = New-Object System.Windows.Forms.Button
$enButton.Text = "EN"
$enButton.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    9
)
$enButton.ForeColor = $textColor
$enButton.BackColor = $panelColor
$enButton.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$enButton.FlatAppearance.BorderSize = 0
$enButton.Location = New-Object System.Drawing.Point(648, 75)
$enButton.Size = New-Object System.Drawing.Size(48, 30)
$enButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$mainPanel.Controls.Add($enButton)

$card = New-Object System.Windows.Forms.Panel
$card.Location = New-Object System.Drawing.Point(45, 125)
$card.Size = New-Object System.Drawing.Size(666, 300)
$card.BackColor = $cardColor

$mainPanel.Controls.Add($card)

$card.Add_SizeChanged({
    Set-RoundedRegion $card 20
})

$welcome = New-Object System.Windows.Forms.Label
$welcome.Text = "Welcome!"
$welcome.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    22,
    [System.Drawing.FontStyle]::Bold
)
$welcome.ForeColor = $textColor
$welcome.AutoSize = $true
$welcome.Location = New-Object System.Drawing.Point(30, 22)

$card.Controls.Add($welcome)

$description = New-Object System.Windows.Forms.Label
$description.Text = "Turn off Activity Windows text"
$description.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    10
)
$description.ForeColor = $mutedColor
$description.AutoSize = $true
$description.Location = New-Object System.Drawing.Point(32, 62)

$card.Controls.Add($description)

$githubButton = New-Object System.Windows.Forms.Button
$githubButton.Text = "GitHub"
$githubButton.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    10
)
$githubButton.ForeColor = $textColor
$githubButton.BackColor = $panelColor
$githubButton.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$githubButton.FlatAppearance.BorderSize = 0
$githubButton.Location = New-Object System.Drawing.Point(30, 105)
$githubButton.Size = New-Object System.Drawing.Size(190, 50)
$githubButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$githubButton.Add_MouseEnter({
    $githubButton.BackColor = $accentColor
})

$githubButton.Add_MouseLeave({
    $githubButton.BackColor = $panelColor
})

$githubButton.Add_Click({
    Start-Process "https://github.com/robby5pryk-sudo"
})

$card.Controls.Add($githubButton)

$youtubeButton = New-Object System.Windows.Forms.Button
$youtubeButton.Text = "YouTube"
$youtubeButton.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    10
)
$youtubeButton.ForeColor = $textColor
$youtubeButton.BackColor = $panelColor
$youtubeButton.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$youtubeButton.FlatAppearance.BorderSize = 0
$youtubeButton.Location = New-Object System.Drawing.Point(235, 105)
$youtubeButton.Size = New-Object System.Drawing.Size(190, 50)
$youtubeButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$youtubeButton.Add_MouseEnter({
    $youtubeButton.BackColor = $accentColor
})

$youtubeButton.Add_MouseLeave({
    $youtubeButton.BackColor = $panelColor
})

$youtubeButton.Add_Click({
    Start-Process "https://www.youtube.com/@BibzS4mpwats"
})

$card.Controls.Add($youtubeButton)

$activeButton = New-Object System.Windows.Forms.Button
$activeButton.Text = "Toggle Active Windows"
$activeButton.Font = New-Object System.Drawing.Font(
    "Segoe UI Semibold",
    10
)
$activeButton.ForeColor = $textColor
$activeButton.BackColor = $accentColor
$activeButton.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$activeButton.FlatAppearance.BorderSize = 0
$activeButton.Location = New-Object System.Drawing.Point(440, 105)
$activeButton.Size = New-Object System.Drawing.Size(195, 50)
$activeButton.Cursor = [System.Windows.Forms.Cursors]::Hand

$activeButton.Add_MouseEnter({
    $activeButton.BackColor = $hoverColor
})

$activeButton.Add_MouseLeave({
    $activeButton.BackColor = $accentColor
})

$card.Controls.Add($activeButton)

$githubText = New-Object System.Windows.Forms.Label
$githubText.Text = "Visit GitHub: github.com/robby5pryk-sudo"
$githubText.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    8.5
)
$githubText.ForeColor = $mutedColor
$githubText.AutoSize = $true
$githubText.Location = New-Object System.Drawing.Point(30, 175)

$card.Controls.Add($githubText)

$youtubeText = New-Object System.Windows.Forms.Label
$youtubeText.Text = "Visit YouTube: youtube.com/@BibzS4mpwats"
$youtubeText.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    8.5
)
$youtubeText.ForeColor = $mutedColor
$youtubeText.AutoSize = $true
$youtubeText.Location = New-Object System.Drawing.Point(30, 200)

$card.Controls.Add($youtubeText)

$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Text = "System Utility • Ready"
$statusLabel.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    9
)
$statusLabel.ForeColor = $successColor
$statusLabel.AutoSize = $true
$statusLabel.Location = New-Object System.Drawing.Point(30, 250)

$card.Controls.Add($statusLabel)

$footer = New-Object System.Windows.Forms.Label
$footer.Text = "Made with Love • 2026"
$footer.Font = New-Object System.Drawing.Font(
    "Segoe UI",
    9
)
$footer.ForeColor = $mutedColor
$footer.AutoSize = $true
$footer.Location = New-Object System.Drawing.Point(45, 475)

$mainPanel.Controls.Add($footer)

function Set-Language {
    param(
        [string]$Language
    )

    $script:currentLanguage = $Language

    if ($Language -eq "ID") {

        $title.Text = "Hapus Teks Active Windows"
        $subtitle.Text = ""

        $langLabel.Text = "Bahasa"

        $welcome.Text = "Selamat Datang!"
        $description.Text = "Matikan teks Activity Windows"

        $activeButton.Text = "Matikan Active Windows"

        $githubText.Text = "Kunjungi GitHub: github.com/robby5pryk-sudo"
        $youtubeText.Text = "Kunjungi YouTube: youtube.com/@BibzS4mpwats"

        if ($statusLabel.ForeColor -eq $successColor) {
            $statusLabel.Text = "System Utility • Siap"
        }

        $footer.Text = "Dibuat dengan Cinta • 2026"

        $idButton.BackColor = $accentColor
        $enButton.BackColor = $panelColor

    }
    else {

        $title.Text = "Delete Active Windows Text"
        $subtitle.Text = ""

        $langLabel.Text = "Language"

        $welcome.Text = "Welcome!"
        $description.Text = "Turn off Activity Windows text"

        $activeButton.Text = "Turn off Active Windows"

        $githubText.Text = "Visit GitHub: github.com/robby5pryk-sudo"
        $youtubeText.Text = "Visit YouTube: youtube.com/@BibzS4mpwats"

        if ($statusLabel.ForeColor -eq $successColor) {
            $statusLabel.Text = "System Utility • Ready"
        }

        $footer.Text = "Made with Love • 2026"

        $idButton.BackColor = $panelColor
        $enButton.BackColor = $accentColor
    }
}

$idButton.Add_Click({
    Set-Language "ID"
})

$enButton.Add_Click({
    Set-Language "EN"
})

$activeButton.Add_Click({

    if ($script:currentLanguage -eq "ID") {

        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "Perintah berikut akan dijalankan melalui Command Prompt sebagai Administrator:`r`n`r`nbcdedit -set TESTSIGNING OFF`r`n`r`nLanjutkan?",
            "Matikan Active Windows",
            [System.Windows.Forms.MessageBoxButtons]::YesNo,
            [System.Windows.Forms.MessageBoxIcon]::Question
        )

    }
    else {

        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "The following command will be executed through Command Prompt as Administrator:`r`n`r`nbcdedit -set TESTSIGNING OFF`r`n`r`nContinue?",
            "Turn Off Active Windows",
            [System.Windows.Forms.MessageBoxButtons]::YesNo,
            [System.Windows.Forms.MessageBoxIcon]::Question
        )
    }

    if ($confirm -ne [System.Windows.Forms.DialogResult]::Yes) {
        return
    }

    try {

        $activeButton.Enabled = $false

        if ($script:currentLanguage -eq "ID") {
            $activeButton.Text = "Menjalankan CMD..."
            $statusLabel.Text = "System Utility • Menjalankan CMD..."
        }
        else {
            $activeButton.Text = "Running CMD..."
            $statusLabel.Text = "System Utility • Running CMD..."
        }

        $statusLabel.ForeColor = $mutedColor

        $cmdPath = Join-Path $env:SystemRoot "System32\cmd.exe"

        $process = Start-Process `
            -FilePath $cmdPath `
            -ArgumentList '/c bcdedit -set TESTSIGNING OFF' `
            -Verb RunAs `
            -Wait `
            -PassThru

        $exitCode = $process.ExitCode

        $activeButton.Enabled = $true

        if ($script:currentLanguage -eq "ID") {

            $activeButton.Text = "Matikan Active Windows"
            $statusLabel.Text = "System Utility • Perintah Berhasil Dijalankan"

            $restart = [System.Windows.Forms.MessageBox]::Show(
                "Command Prompt telah selesai menjalankan perintah:`r`n`r`nbcdedit -set TESTSIGNING OFF`r`n`r`nRestart Windows sekarang agar perubahan boot configuration dapat diterapkan?",
                "Perintah Berhasil",
                [System.Windows.Forms.MessageBoxButtons]::YesNo,
                [System.Windows.Forms.MessageBoxIcon]::Information
            )

        }
        else {

            $activeButton.Text = "Turn off Active Windows"
            $statusLabel.Text = "System Utility • Command Executed"

            $restart = [System.Windows.Forms.MessageBox]::Show(
                "Command Prompt has finished running the command:`r`n`r`nbcdedit -set TESTSIGNING OFF`r`n`r`nRestart Windows now to apply the boot configuration changes?",
                "Command Executed",
                [System.Windows.Forms.MessageBoxButtons]::YesNo,
                [System.Windows.Forms.MessageBoxIcon]::Information
            )
        }

        $statusLabel.ForeColor = $successColor

        if ($restart -eq [System.Windows.Forms.DialogResult]::Yes) {

            Start-Process `
                -FilePath "$env:SystemRoot\System32\shutdown.exe" `
                -ArgumentList "/r /t 0"

        }
        else {

            if ($script:currentLanguage -eq "ID") {

                [System.Windows.Forms.MessageBox]::Show(
                    "Oke.`r`n`r`nWindows tidak akan direstart sekarang.`r`n`r`nSilakan restart Windows nanti agar konfigurasi boot dapat diterapkan.",
                    "Restart Nanti",
                    [System.Windows.Forms.MessageBoxButtons]::OK,
                    [System.Windows.Forms.MessageBoxIcon]::Information
                )

            }
            else {

                [System.Windows.Forms.MessageBox]::Show(
                    "Okay.`r`n`r`nWindows will not restart now.`r`n`r`nPlease restart Windows later to apply the boot configuration.",
                    "Restart Later",
                    [System.Windows.Forms.MessageBoxButtons]::OK,
                    [System.Windows.Forms.MessageBoxIcon]::Information
                )
            }
        }

    }
    catch {

        $activeButton.Enabled = $true

        if ($script:currentLanguage -eq "ID") {
            $activeButton.Text = "Matikan Active Windows"
            $statusLabel.Text = "System Utility • Error"
        }
        else {
            $activeButton.Text = "Turn off Active Windows"
            $statusLabel.Text = "System Utility • Error"
        }

        $statusLabel.ForeColor = $errorColor

        if ($script:currentLanguage -eq "ID") {

            [System.Windows.Forms.MessageBox]::Show(
                "Command Prompt tidak dapat dijalankan.`r`n`r`nError:`r`n$($_.Exception.Message)",
                "Error",
                [System.Windows.Forms.MessageBoxButtons]::OK,
                [System.Windows.Forms.MessageBoxIcon]::Error
            )

        }
        else {

            [System.Windows.Forms.MessageBox]::Show(
                "Command Prompt could not be started.`r`n`r`nError:`r`n$($_.Exception.Message)",
                "Error",
                [System.Windows.Forms.MessageBoxButtons]::OK,
                [System.Windows.Forms.MessageBoxIcon]::Error
            )
        }
    }
})

Set-Language "ID"

$form.Opacity = 0

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 15

$timer.Add_Tick({

    if ($form.Opacity -lt 1) {

        $form.Opacity += 0.08

    }
    else {

        $form.Opacity = 1
        $timer.Stop()

    }
})

$timer.Start()

[System.Windows.Forms.Application]::Run($form)