function Installation()
{
param([string] $ftp, [string] $ftpUser,[string] $ftpPassword, [string] $masterUri,[string] $publicIp, [string] $isMaster)
	
	#create job for changing the ip when the machine start
	$startTrigger = New-ScheduledTaskTrigger -AtStartup
	$action = New-ScheduledTaskAction –Execute "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" "C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime\Misc\Install\changefile.ps1"
	Register-ScheduledTask –TaskName "changefile" -Action $action –Trigger $startTrigger –User "Aneka"
	
	#Enable network discovering and file sharing
	Set-Service FDResPub -startuptype "manual"
	Set-Service SSDPSRV -startuptype "manual"
	Set-Service upnphost -startuptype "manual"
	Start-Service -displayname "Function Discovery Resource Publication"
	Start-Service -displayname "SSDP Discovery"
	Start-Service -displayname "UPnP Device Host"
	netsh advfirewall firewall set rule group="File and Printer Sharing" new enable=Yes
	netsh advfirewall firewall set rule group="network discovery" new enable=yes
	netsh advfirewall firewall set rule group="network discovery" new enable=yes
	
	#Open Aneka ports, PowerShell ports and file sharing ports
	netsh advfirewall firewall add rule name="Aneka Daemon" dir=in action=allow protocol=TCP localport=9000
	netsh advfirewall firewall add rule name="Aneka Daemon" dir=out action=allow protocol=TCP localport=9000
	netsh advfirewall firewall add rule name="Aneka Container" dir=in action=allow protocol=TCP localport=9090
	netsh advfirewall firewall add rule name="Aneka Container" dir=out action=allow protocol=TCP localport=9090
	netsh advfirewall firewall add rule name="Aneka storage" dir=in action=allow protocol=TCP localport=9091
	netsh advfirewall firewall add rule name="Aneka storage" dir=out action=allow protocol=TCP localport=9091
	netsh advfirewall firewall add rule name="Aneka Adi" dir=in action=allow protocol=TCP localport=9092
	netsh advfirewall firewall add rule name="Aneka Adi" dir=out action=allow protocol=TCP localport=9092                                                             
	netsh advfirewall firewall add rule name="Aneka PS1" dir=in action=allow protocol=TCP localport=5986
	netsh advfirewall firewall add rule name="Aneka PS1" dir=out action=allow protocol=TCP localport=5986
	netsh advfirewall firewall add rule name="Aneka PS2" dir=in action=allow protocol=TCP localport=5985
	netsh advfirewall firewall add rule name="Aneka PS2" dir=out action=allow protocol=TCP localport=5985
	netsh advfirewall firewall add rule name="SMB TCP" dir=in action=allow protocol=TCP localport=135-139
	netsh advfirewall firewall add rule name="SMB TCP" dir=out action=allow protocol=TCP localport=135-139
	netsh advfirewall firewall add rule name="SMB UDP" dir=in action=allow protocol=UDP localport=135-139
	netsh advfirewall firewall add rule name="SMB UDP" dir=out action=allow protocol=UDP localport=135-139
	netsh advfirewall firewall add rule name="DIRECT SMB TCP" dir=in action=allow protocol=TCP localport=445
	netsh advfirewall firewall add rule name="DIRECT SMB TCP" dir=out action=allow protocol=TCP localport=445
	netsh advfirewall firewall add rule name="DIRECT SMB UDP" dir=in action=allow protocol=UDP localport=445
	netsh advfirewall firewall add rule name="DIRECT SMB UDP" dir=out action=allow protocol=UDP localport=445
	
	#Install .Net framework
	#Install-WindowsFeature Net-Framework-Core -source \\\\network\\share\\sxs                                 

    #Install .Net framework windows server 2012 R2
    wusa.exe /uninstall /kb:2966828 /quiet /log /norestart
    $SourcePath = "%Temp%\sxs"
    Install-WindowsFeature NET-Framework-Core -Source $SourcePath

	#Aneka Installation
	#Creating Aneka_Home
	$anekafile = "C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime"
	New-Item -Path $anekafile -ItemType directory -force
	
	#Creating temporal file to save the ftp downloads
	$temp = "C:\temp"
	New-Item -Path $temp -ItemType directory -force

	#Downloading daemon code and container installation code
	$sourceDaemon = $ftp+"Daemon.zip" 
    
	$destinationDaemon = "c:\temp\Daemon.zip"
	$sourceMisc = $ftp+"Misc.zip" 
	$destinationMisc = "c:\temp\Misc.zip"
	$wc = New-Object System.Net.WebClient
	$wc.credentials = New-Object system.net.networkcredential($ftpUser,$ftpPassword)
	$wc.DownloadFile($sourceDaemon, $destinationDaemon)
	$wc.DownloadFile($sourceMisc, $destinationMisc)

	#Unziping the files in the Aneka_home
	$shell = new-object -com shell.application
	$zip = $shell.NameSpace("c:\temp\Daemon.zip")
	foreach($item in $zip.items()) { $shell.Namespace("C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime").copyhere($item,0x14) }
	$zip = $shell.NameSpace("c:\temp\Misc.zip")
	foreach($item in $zip.items()) { $shell.Namespace("C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime").copyhere($item,0x14) }

	#Modifing the configuration file with the master ip and worker ip
	cd 'C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime\Misc\Install\InstallContainer'
	$content = Get-Content "config.xml"
    $r1 = "<IndexNodeUri>"+$masterUri+"</IndexNodeUri>"
	$content -replace "<IndexNodeUri>(.*)</IndexNodeUri>", $r1  | Set-Content "config.xml"
	$content = Get-Content "config.xml"
    $r2 = "<PublicIP>"+$publicIp+"</PublicIP>"
	$content -replace "<PublicIP>(.*)</PublicIP>", $r2  | Set-Content "config.xml"
	$content = Get-Content "config.xml"
    $r3 = "<IsMasterNode>"+$isMaster+"</IsMasterNode>"
	$content -replace "<IsMasterNode>(.*)</IsMasterNode>", $r3  | Set-Content "config.xml"
    
	#Install Daemon
	cd 'C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime\Misc\Install'
	./PreInstallDaemonService.bat
	./InstallDaemonService.bat
	./StartDaemonService.bat
    
	#Install Container
	cd 'C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime\Misc\Install\InstallContainer'
	./Aneka.Runtime.Provisioning.RemoteContainer.exe
    
}