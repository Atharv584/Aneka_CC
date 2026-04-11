#Three variable should be set before using this script: $IndexServerUri, $PortMaster, $DeployName

cd "C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Misc\Install"
$service = Get-Service -Name "Aneka::Daemon"
if ($service.Status -eq "Running"){.\StopDaemonService.bat}

#Daemon

$path = "C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime\Daemon\daemon.xml" 
$publicIP = (Get-WmiObject -class win32_NetworkAdapterConfiguration -Filter 'ipenabled = "true"').ipaddress[0]
$IP = "tcp://"+$publicIP+":9000/daemon"
$xml = [xml](Get-Content $path)
$node = $xml.configuration.Groups.Group | where {$_.name -eq 'Daemon'}
$property =  $node.Property | where {$_.name -eq 'PublicIP'}
$property.value = $publicIP
$property =  $node.Property | where {$_.name -eq 'IP'}
$property.value =  $IP
$xml.Save($path)

#Container 

$path = "C:\Program Files (x86)\Manjrasoft\Aneka.4.0\Runtime\Daemon\Containers\" 
$containers = Get-ChildItem $path
$configfile = $containers[0].FullName + "\Aneka.cfg.xml"
$content = [xml](Get-Content $configfile)
$node = $content.Configuration
$node.Id = $publicIP+"-9090"
$node.Name = $publicIP+"-9090"
$node.PublicIP = $publicIP
$node.IndexServerUri = $IndexServerUri
$node.Port = $PortMaster
$content.Save($configfile)
#Rename container folder name to make it unique, we change the name to the name of deploymnet
Rename-Item -path $containers[0].FullName -newName $DeployName

#start Daemon

.\StartDaemonService.bat
#Start-Sleep -s 10
