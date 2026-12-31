<# :
@echo off
set "CLE=%~f0"
powershell -NoProfile -Command "$q=[string][char]39; $g=[string][char]34; $p=$env:CLE.Replace($q,$q+$q); Start-Process powershell -Verb RunAs -WindowStyle Hidden -ArgumentList ('-NoProfile -STA -Command '+$g+'iex (Get-Content -LiteralPath '+$q+$p+$q+' -Raw -Encoding UTF8)'+$g)"
exit /b
#>

# ===== Reglage : au-dela de cette taille, un disque USB est ignore =====
$MaxGo = 256
$capture = $env:BURNUSB_CAPTURE   # test : image de la fenetre, sans toucher aux disques

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

$dossier = Join-Path $env:APPDATA 'Burnusb'
$icone = Join-Path $dossier 'Burnusb.ico'
try {
    if (-not (Test-Path $dossier)) { New-Item -ItemType Directory $dossier | Out-Null }
    [IO.File]::WriteAllBytes($icone, [Convert]::FromBase64String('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'))
} catch {}

# Disque qui contient ce programme : jamais propose
$diskScript = $null
if ($env:CLE -match '^([A-Za-z]):') {
    $diskScript = (Get-Partition -DriveLetter $Matches[1] -ErrorAction SilentlyContinue).DiskNumber
}

[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Burnusb" Width="300" SizeToContent="Height" WindowStyle="None" AllowsTransparency="True"
        Background="Transparent" ResizeMode="NoResize" Topmost="True">
  <Window.Resources>
    <Style TargetType="CheckBox">
      <Setter Property="Foreground" Value="#D9CFD0"/>
      <Setter Property="FontFamily" Value="Segoe UI"/>
      <Setter Property="FontSize" Value="12"/>
      <Setter Property="Margin" Value="0,4,0,0"/>
      <Setter Property="VerticalContentAlignment" Value="Center"/>
    </Style>
    <Style TargetType="RadioButton">
      <Setter Property="Foreground" Value="#D9CFD0"/>
      <Setter Property="FontFamily" Value="Segoe UI Semibold"/>
      <Setter Property="FontSize" Value="12"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Margin" Value="2,0"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="RadioButton">
            <Border x:Name="fond" CornerRadius="5" Background="#22E3242B" BorderBrush="#55E3242B" BorderThickness="1" Padding="0,5">
              <ContentPresenter HorizontalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="fond" Property="Background" Value="#E3242B"/>
                <Setter Property="Foreground" Value="White"/>
              </Trigger>
              <Trigger Property="IsEnabled" Value="False">
                <Setter TargetName="fond" Property="Opacity" Value="0.45"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
  </Window.Resources>
  <Border Name="cadre" CornerRadius="6" Background="#E60C0A0B" BorderBrush="#99E3242B" BorderThickness="1" Padding="14,10,14,12" Margin="10">
    <Border.Effect><DropShadowEffect x:Name="halo" BlurRadius="18" ShadowDepth="0" Opacity="0.55" Color="#E3242B"/></Border.Effect>
    <Border.ContextMenu>
      <ContextMenu>
        <MenuItem Name="mRaccourci" Header="Créer un raccourci sur le bureau"/>
        <MenuItem Name="mQuit" Header="Quitter"/>
      </ContextMenu>
    </Border.ContextMenu>
    <StackPanel>
      <DockPanel>
        <Viewbox Width="26" Height="26" Margin="0,0,8,0">
          <Canvas Width="64" Height="64">
            <Rectangle Canvas.Left="20" Canvas.Top="9" Width="16" Height="16" RadiusX="2" RadiusY="2" Fill="#D9CFD0"/>
            <Rectangle Canvas.Left="23.5" Canvas.Top="13" Width="3" Height="4" Fill="#0C0A0B"/>
            <Rectangle Canvas.Left="29.5" Canvas.Top="13" Width="3" Height="4" Fill="#0C0A0B"/>
            <Rectangle Canvas.Left="15" Canvas.Top="21" Width="26" Height="35" RadiusX="7" RadiusY="7" Fill="#E3242B"/>
            <Path Fill="#FFB23E" Data="M47,11 L50,19 58,22 50,25 47,33 44,25 36,22 44,19 Z"/>
            <Path Fill="#F3EDED" Data="M52,33 L53.7,37.3 58,39 53.7,40.7 52,45 50.3,40.7 46,39 50.3,37.3 Z"/>
          </Canvas>
        </Viewbox>
        <TextBlock Name="bQuit" DockPanel.Dock="Right" Text="&#xE8BB;" FontFamily="Segoe Fluent Icons, Segoe MDL2 Assets" FontSize="11" Foreground="#9A8E90" Background="Transparent" Cursor="Hand" ToolTip="Quitter" Padding="6,4,0,4" VerticalAlignment="Center"/>
        <TextBlock Name="bMin" DockPanel.Dock="Right" Text="&#xE921;" FontFamily="Segoe Fluent Icons, Segoe MDL2 Assets" FontSize="11" Foreground="#9A8E90" Background="Transparent" Cursor="Hand" ToolTip="Réduire" Padding="6,4,6,4" VerticalAlignment="Center"/>
        <TextBlock Text="BURNUSB" Foreground="#E3242B" FontFamily="Bahnschrift" FontStretch="SemiCondensed" FontWeight="SemiBold" FontSize="15" VerticalAlignment="Center">
          <TextBlock.Effect><DropShadowEffect BlurRadius="10" ShadowDepth="0" Opacity="0.9" Color="#E3242B"/></TextBlock.Effect>
        </TextBlock>
      </DockPanel>

      <StackPanel Name="liste" Margin="0,8,0,0" MinHeight="44"/>
      <Rectangle Height="1" Fill="#40E3242B" Margin="0,8,0,8"/>

      <UniformGrid Name="formats" Rows="1">
        <RadioButton Content="exFAT" IsChecked="True" GroupName="f"/>
        <RadioButton Content="NTFS" GroupName="f"/>
        <RadioButton Content="FAT32" GroupName="f"/>
        <RadioButton Name="ext4" Content="ext4" GroupName="f" ToolTip="Pour Linux (illisible sous Windows)"/>
      </UniformGrid>
      <CheckBox Name="complet" Content="Effacement complet (long)" Margin="0,8,0,0"/>

      <Button Name="bouton" Content="EFFACER" Margin="0,10,0,0" Height="34" Cursor="Hand" Foreground="#F3EDED" FontFamily="Segoe UI Semibold" FontSize="13">
        <Button.Template>
          <ControlTemplate TargetType="Button">
            <Border x:Name="b" CornerRadius="6" Background="#33E3242B" BorderBrush="#88E3242B" BorderThickness="1">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Background" Value="#AAE3242B"/></Trigger>
              <Trigger Property="IsEnabled" Value="False"><Setter TargetName="b" Property="Opacity" Value="0.45"/></Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Button.Template>
      </Button>

      <CheckBox Name="atelier" Content="Mode atelier (efface dès le branchement)" Margin="0,10,0,0" Foreground="#FFB23E"/>
      <TextBlock Name="etat" Text="Branche une clé, coche-la, puis EFFACER." Foreground="#7A6E70" FontFamily="Segoe UI" FontSize="11" TextWrapping="Wrap" Margin="0,8,0,0"/>
    </StackPanel>
  </Border>
</Window>
'@

$win = [Windows.Markup.XamlReader]::Load((New-Object Xml.XmlNodeReader $xaml))
$liste   = $win.FindName('liste')
$fs      = $win.FindName('formats')
$complet = $win.FindName('complet')
$bouton  = $win.FindName('bouton')
$atelier = $win.FindName('atelier')
$etat    = $win.FindName('etat')
$cadre   = $win.FindName('cadre')
if (Test-Path $icone) { $win.Icon = [Windows.Media.Imaging.BitmapFrame]::Create([Uri]$icone) }

$zone = [Windows.SystemParameters]::WorkArea
$win.Left = $zone.Right - 330
$win.Top = $zone.Bottom - 440

$script:cles = @()
$script:signature = $null
$script:occupe = $false
$script:vues = @{}      # cles a ne pas effacer automatiquement

# Laisse la fenetre se redessiner et repondre pendant une attente
function Invoke-Pompe {
    $script:trame = New-Object Windows.Threading.DispatcherFrame
    [void]$win.Dispatcher.BeginInvoke([Windows.Threading.DispatcherPriority]::Background,
        [Action]{ $script:trame.Continue = $false })
    [Windows.Threading.Dispatcher]::PushFrame($script:trame)
}

function Show-Question($texte, $titre) {
    [Windows.MessageBox]::Show($win, $texte, $titre, 'YesNo', 'Warning', 'No') -eq 'Yes'
}

function Get-Cles {
    Get-Disk -ErrorAction SilentlyContinue | Where-Object {
        $_.BusType -eq 'USB' -and -not $_.IsBoot -and -not $_.IsSystem -and
        $_.Size -gt 0 -and $_.Size -le ($MaxGo * 1GB) -and $_.Number -ne $diskScript
    } | Sort-Object Number
}

function Get-Libelle($d) {
    $lettres = (Get-Partition -DiskNumber $d.Number -ErrorAction SilentlyContinue |
        Where-Object DriveLetter | ForEach-Object { "$($_.DriveLetter):" }) -join ' '
    '{0}  {1}  ({2:N1} Go)' -f $lettres, $d.FriendlyName, ($d.Size / 1GB)
}

function Get-Id($d) { "$($d.Number)|$($d.UniqueId)|$($d.Size)" }

# Vrai support amovible : ecarte les disques durs et SSD externes
function Test-Amovible($d) {
    $w = Get-CimInstance Win32_DiskDrive -Filter "Index=$($d.Number)" -ErrorAction SilentlyContinue
    return ($w.MediaType -eq 'Removable Media')
}

function Set-Commandes($actif) {
    foreach ($c in $bouton, $liste, $fs, $complet) { $c.IsEnabled = $actif }
}

function Update-Liste {
    if ($script:occupe) { return }
    $nouvelles = @(Get-Cles)
    $libelles = @($nouvelles | ForEach-Object { Get-Libelle $_ })
    $sig = (@($nouvelles | ForEach-Object { Get-Id $_ }) + $libelles) -join ';'
    if ($sig -ceq $script:signature) { return }
    $cochees = @($liste.Children | Where-Object { $_.IsChecked -and $_.Tag } | ForEach-Object { $_.Tag.UniqueId })
    $script:signature = $sig
    $script:cles = $nouvelles
    $liste.Children.Clear()
    if ($nouvelles.Count -eq 0) {
        $vide = New-Object Windows.Controls.TextBlock
        $vide.Text = 'Aucune clé branchée'
        $vide.Foreground = [Windows.Media.Brushes]::Gray
        $vide.HorizontalAlignment = 'Center'
        $vide.Margin = '0,12,0,0'
        [void]$liste.Children.Add($vide)
        return
    }
    for ($i = 0; $i -lt $nouvelles.Count; $i++) {
        $case = New-Object Windows.Controls.CheckBox
        $texte = New-Object Windows.Controls.TextBlock
        $texte.Text = $libelles[$i]
        $texte.TextWrapping = 'Wrap'
        $texte.MaxWidth = 240
        $case.Content = $texte
        $case.Tag = $nouvelles[$i]
        $case.IsChecked = ($cochees -contains $nouvelles[$i].UniqueId)
        [void]$liste.Children.Add($case)
    }
}

# Outils Linux (Cygwin + paquet e2fsprogs) pour le format ext4
$cygwin = 'C:\cygwin64'
$mke2fs = "$cygwin\usr\sbin\mke2fs.exe"
if (-not (Test-Path $mke2fs)) {
    $bExt4 = $win.FindName('ext4')
    $bExt4.IsEnabled = $false
    $bExt4.ToolTip = 'Il faut Cygwin avec le paquet e2fsprogs'
    [Windows.Controls.ToolTipService]::SetShowOnDisabled($bExt4, $true)
}

function Invoke-Outil($exe, $arguments) {
    $out = [IO.Path]::GetTempFileName()
    $err = [IO.Path]::GetTempFileName()
    try {
        $env:PATH = "$cygwin\bin;$env:PATH"
        $p = Start-Process $exe -ArgumentList $arguments -WindowStyle Hidden -PassThru -RedirectStandardOutput $out -RedirectStandardError $err -ErrorAction Stop
        $null = $p.Handle
        while (-not $p.HasExited) {
            Invoke-Pompe
            Start-Sleep -Milliseconds 50
        }
        [pscustomobject]@{ Code = $p.ExitCode; Texte = @(Get-Content -LiteralPath $out, $err | Where-Object { $_.Trim() }) }
    } finally {
        Remove-Item -LiteralPath $out, $err -ErrorAction SilentlyContinue
    }
}

# Nom Cygwin du disque : 0 = sda, 1 = sdb... On compare les tailles avant d'ecrire.
function Get-NomLinux($d) {
    if ($d.Number -gt 25) { return $null }
    $nom = 'sd' + [char](97 + $d.Number)
    $partition = Get-Partition -DiskNumber $d.Number -PartitionNumber 1 -ErrorAction SilentlyContinue
    if (-not $partition) { return $null }
    $table = (Invoke-Outil "$cygwin\bin\cat.exe" '/proc/partitions').Texte
    foreach ($controle in @(@($nom, $d.Size), @("${nom}1", $partition.Size))) {
        $ligne = $table | Where-Object { ($_.Trim() -split '\s+')[3] -ceq $controle[0] }
        if (-not $ligne) { return $null }
        $octets = [double]($ligne.Trim() -split '\s+')[2] * 1024
        if ([math]::Abs($octets - $controle[1]) -gt 1MB) { return $null }
    }
    "/dev/${nom}1"
}

# Renvoie $null si la partition est bien en ext4, sinon la raison de l'echec
function Format-Ext4($d) {
    Update-Disk -Number $d.Number -ErrorAction SilentlyContinue
    try {
        $cible = Get-NomLinux $d
        if (-not $cible) { return 'la clé n''a pas été identifiée avec certitude, rien n''a été formaté.' }
        # root_owner : le premier utilisateur Linux pourra ecrire sur la cle
        $r = Invoke-Outil $mke2fs "-t ext4 -F -L CLE -E root_owner=1000:1000,nodiscard $cible"
        if ($r.Code -ne 0) { return "le formatage ext4 a échoué (code $($r.Code)). $(($r.Texte | Select-Object -Last 2) -join ' ')" }
        $v = Invoke-Outil "$cygwin\usr\sbin\dumpe2fs.exe" "-h $cible"
        if ($v.Code -ne 0 -or -not ($v.Texte -match 'volume name:\s+CLE')) { return 'le format ext4 n''est pas présent après l''opération.' }
        return $null
    } catch {
        return "outil ext4 : $($_.Exception.Message)"
    }
}

# Renvoie $null si la cle est effacee et reformatee, sinon la raison de l'echec
function Clear-Cle($d) {
    # Verification de derniere seconde : c'est bien la meme cle ?
    $actuel = Get-Cles | Where-Object {
        $_.Number -eq $d.Number -and $_.UniqueId -eq $d.UniqueId -and $_.Size -eq $d.Size
    }
    if (-not $actuel) { return 'la clé a été débranchée ou remplacée.' }

    $nettoyage = if ($complet.IsChecked) { 'clean all' } else { 'clean' }
    $format = ($fs.Children | Where-Object { $_.IsChecked }).Content
    # Windows ne formate pas en FAT32 au-dela de 32 Go : partition limitee
    $partition = 'create partition primary'
    if ($format -eq 'FAT32' -and $d.Size -gt 32GB) { $partition += ' size=32000' }
    $tmp = [IO.Path]::GetTempFileName()
    $sortie = [IO.Path]::GetTempFileName()
    try {
        $suite = if ($format -eq 'ext4') { 'set id=83 override noerr', 'remove noerr' }
                 else { "format fs=$format label=CLE quick", 'assign noerr' }
        @(
            "select disk $($d.Number)"
            'attributes disk clear readonly noerr'
            $nettoyage
            $partition
            $suite
        ) | Set-Content -LiteralPath $tmp -Encoding ASCII

        $p = Start-Process diskpart.exe -ArgumentList "/s `"$tmp`"" -WindowStyle Hidden -PassThru -RedirectStandardOutput $sortie -ErrorAction Stop
        $null = $p.Handle
        while (-not $p.HasExited) {
            Invoke-Pompe
            Start-Sleep -Milliseconds 50
        }
        $texte = @(Get-Content -LiteralPath $sortie -Encoding Oem | Where-Object { $_.Trim() })
        $code = $p.ExitCode
    } catch {
        return "impossible de lancer diskpart : $($_.Exception.Message)"
    } finally {
        Remove-Item -LiteralPath $tmp, $sortie -ErrorAction SilentlyContinue
    }

    # On ne se fie pas au seul code de retour : la cle doit porter le bon format
    if ($code -eq 0 -and $format -eq 'ext4') { return (Format-Ext4 $d) }
    if ($code -eq 0) {
        for ($essai = 0; $essai -lt 10; $essai++) {
            Update-Disk -Number $d.Number -ErrorAction SilentlyContinue
            $volume = Get-Partition -DiskNumber $d.Number -ErrorAction SilentlyContinue |
                Get-Volume -ErrorAction SilentlyContinue | Where-Object FileSystem -eq $format
            if ($volume) { return $null }
            Invoke-Pompe
            Start-Sleep -Milliseconds 500
        }
    }

    $disque = Get-Disk -Number $d.Number -ErrorAction SilentlyContinue
    if (-not $disque -or $disque.UniqueId -ne $d.UniqueId) { return 'la clé a disparu pendant l''opération.' }
    if ($disque.IsReadOnly -or ($texte -match 'protég|protected')) { return 'la clé est protégée en écriture.' }
    $fin = ($texte | Select-Object -Last 2) -join ' '
    if ($code -eq 0) { return "le format $format n'est pas présent après l'opération. $fin" }
    return "diskpart a échoué (code $code). $fin"
}

function Write-Journal($ligne) {
    try {
        Add-Content -LiteralPath (Join-Path $dossier 'journal.log') -Encoding UTF8 -Value "$(Get-Date -Format 'dd/MM/yyyy HH:mm')  $ligne"
    } catch {}
}

function Show-Echec($texte) {
    [System.Media.SystemSounds]::Hand.Play()
    $win.WindowState = 'Normal'
    [void][Windows.MessageBox]::Show($win,
        "$texte`n`nNe considère pas ce support comme effacé.", 'Échec', 'OK', 'Error')
}

function Start-Atelier {
    if ($script:occupe -or -not $atelier.IsChecked) { return }
    $presentes = @(Get-Cles)

    # Une cle debranchee est oubliee : rebranchee, elle sera de nouveau effacee
    $ids = @($presentes | ForEach-Object { Get-Id $_ })
    foreach ($k in @($script:vues.Keys)) {
        if ($ids -notcontains $k) { $script:vues.Remove($k) }
    }

    $d = $presentes | Where-Object { -not $script:vues.ContainsKey((Get-Id $_)) } | Select-Object -First 1
    if (-not $d) { return }
    $script:vues[(Get-Id $d)] = $true

    if (-not (Test-Amovible $d)) {
        $etat.Text = "Ignoré (disque externe ?) : $($d.FriendlyName)"
        return
    }

    $script:occupe = $true
    $nom = Get-Libelle $d
    [System.Media.SystemSounds]::Exclamation.Play()
    for ($s = 5; $s -gt 0; $s--) {
        $etat.Text = "Effacement dans $s s : $nom"
        for ($t = 0; $t -lt 20; $t++) {
            Invoke-Pompe
            Start-Sleep -Milliseconds 50
        }
        if (-not $atelier.IsChecked) { break }
    }

    if ($atelier.IsChecked) {
        $atelier.IsEnabled = $false
        $etat.Text = "Effacement en cours... ne débranche rien."
        $erreur = Clear-Cle $d
        if (-not $erreur) {
            $etat.Text = "OK, tu peux retirer : $($d.FriendlyName)"
            [System.Media.SystemSounds]::Asterisk.Play()
        } else {
            $etat.Text = "ÉCHEC : $($d.FriendlyName)"
            Write-Journal "ÉCHEC  $nom : $erreur"
            Show-Echec "$nom`n$erreur"
        }
        $atelier.IsEnabled = $true
    } else {
        $etat.Text = 'Annulé.'
    }
    $script:occupe = $false
    $script:signature = $null
}

function Set-Couleur($hex) {
    $couleur = [Windows.Media.ColorConverter]::ConvertFromString($hex)
    $cadre.BorderBrush = New-Object Windows.Media.SolidColorBrush $couleur
    $cadre.Effect.Color = $couleur
}

$bouton.Add_Click({
    $choix = @($liste.Children | Where-Object { $_.IsChecked -and $_.Tag } | ForEach-Object { $_.Tag })
    if ($choix.Count -eq 0) { $etat.Text = 'Coche au moins une clé.'; return }

    $script:occupe = $true
    $noms = ($choix | ForEach-Object { Get-Libelle $_ }) -join "`n"
    if (-not (Show-Question "TOUT le contenu sera perdu :`n`n$noms`n`nContinuer ?" 'Confirmation')) {
        $script:occupe = $false
        return
    }

    Set-Commandes $false
    $atelier.IsEnabled = $false
    $ok = 0
    $i = 0
    $echecs = @()
    foreach ($d in $choix) {
        $i++
        $etat.Text = "Effacement $i / $($choix.Count)... ne débranche rien."
        $nom = Get-Libelle $d
        $erreur = Clear-Cle $d
        if (-not $erreur) { $ok++ }
        else {
            $echecs += "$nom`n$erreur"
            Write-Journal "ÉCHEC  $nom : $erreur"
        }
    }
    Set-Commandes $true
    $atelier.IsEnabled = $true
    $script:occupe = $false
    $script:signature = $null
    Update-Liste
    $etat.Text = "Terminé : $ok réussie(s) sur $($choix.Count)."
    if ($echecs.Count -gt 0) {
        $etat.Text = "ÉCHEC pour $($echecs.Count) clé(s) sur $($choix.Count)."
        $script:occupe = $true
        Show-Echec ($echecs -join "`n`n")
        $script:occupe = $false
    } else {
        [System.Media.SystemSounds]::Asterisk.Play()
    }
})

$atelier.Add_Checked({
    $script:occupe = $true
    if (Show-Question "Chaque clé branchée à partir de maintenant sera EFFACÉE sans autre confirmation, après 5 secondes.`n`nLes clés déjà branchées ne sont pas touchées.`n`nActiver ?" 'Mode atelier') {
        $script:vues = @{}
        Get-Cles | ForEach-Object { $script:vues[(Get-Id $_)] = $true }
        Set-Commandes $false
        Set-Couleur '#FFB23E'
        $etat.Text = 'Mode atelier actif : branche une clé.'
    } else {
        $atelier.IsChecked = $false
    }
    $script:occupe = $false
})

$atelier.Add_Unchecked({
    Set-Commandes $true
    Set-Couleur '#E3242B'
    $etat.Text = 'Mode atelier arrêté.'
})

$win.Add_MouseLeftButtonDown({ try { $win.DragMove() } catch {} })
$win.FindName('bMin').Add_MouseLeftButtonDown({ param($s, $e) $e.Handled = $true; $win.WindowState = 'Minimized' })
$win.FindName('bQuit').Add_MouseLeftButtonDown({ param($s, $e) $e.Handled = $true; $win.Close() })
$win.FindName('mQuit').Add_Click({ $win.Close() })
$win.FindName('mRaccourci').Add_Click({
    $lien = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Burnusb.lnk'
    $r = (New-Object -ComObject WScript.Shell).CreateShortcut($lien)
    $r.TargetPath = $env:CLE
    $r.IconLocation = "$icone,0"
    $r.WindowStyle = 7
    $r.Save()
    $etat.Text = 'Raccourci créé sur le bureau.'
})

# Fermer pendant le decompte annule ; pendant un effacement, c'est bloque
$win.Add_Closing({ param($s, $e)
    if ($script:occupe) { $e.Cancel = $true; if ($atelier.IsEnabled) { $atelier.IsChecked = $false } }
})

$minuteur = New-Object Windows.Threading.DispatcherTimer
$minuteur.Interval = [TimeSpan]::FromSeconds(3)
$minuteur.Add_Tick({ Update-Liste; Start-Atelier })

$win.Add_ContentRendered({
    Update-Liste
    if (-not $capture) { $minuteur.Start(); return }
    $win.UpdateLayout()
    $el = $win.Content
    $bmp = New-Object Windows.Media.Imaging.RenderTargetBitmap ([int](($el.ActualWidth + 20) * 2)), ([int](($el.ActualHeight + 20) * 2)), 192, 192, ([Windows.Media.PixelFormats]::Pbgra32)
    $bmp.Render($el)
    $enc = New-Object Windows.Media.Imaging.PngBitmapEncoder
    $enc.Frames.Add([Windows.Media.Imaging.BitmapFrame]::Create($bmp))
    $flux = [IO.File]::Create($capture); $enc.Save($flux); $flux.Close()
    $win.Close()
})

[void]$win.ShowDialog()
