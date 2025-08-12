# ===================================================================================
# PHASE 1: PREPARATION AND ENVIRONMENT SETUP
# ===================================================================================
Write-Host "PHASE 1: PREPARATION AND ENVIRONMENT SETUP" -ForegroundColor Yellow

#Mods=MinimalDisplayBars;WCI;HasBeenRead;CommonSense;ManageContainers;FuelSideIndicator;modmanager;MoreDescriptionForTraits;VanillaVehiclesAnimated;ObviousCollecting;SkizotsCarryableEverything;ClearDescriptionForMoodles;NamedSkillVHSTapes;SimpleLockpicking;VanillaGearExpanded;ProximityInventory;GydesTraitMagazines;BecomeDesensitized;BombsSpawnAsLoot;CanteensAndBottles;CatsFasterReadingMod;DigWorms;MoreVarietyLoot;RealisticDurabilities;ShineTogether;MGRS;FancyHandwork;MapLegendUI;BreakingIn;BecomeBrave;TheWorkshop;noirrsling;VehicleRepairOverhaul;modoptions

# Step 1.1: Define Core Inputs
$zomboidAppID = "108600"
$numericIDList = @(
    "2004998206",
    "2619072426",
    "2544353492",
    "2875848298",
    "2650547917",
    "2616986064",
    "2694448564",
    "2685168362",
    "3281755175",
    "3056538624",
    "2921029369",
    "2763647806",
    "2732294885",
    "2991923398",
    "3401134276",
    "2847184718",
    "3342191739",
    "2627877543",
    "2894528857",
    "2863949128",
    "2690908199",
    "3162507273",
    "3427382678",
    "1095810873",
    "3236042638",
    "2928660831",
    "2904920097",
    "2710167561",
    "2978007916",
    "2809204984",
    "2680473910",
    "2786499395",
    "2757712197",
	"2169435993"
)
$textIDMap = @{
    "2004998206" = "MinimalDisplayBars";
    "2619072426" = "WCI";
    "2544353492" = "HasBeenRead";
    "2875848298" = "CommonSense";
    "2650547917" = "ManageContainers";
    "2616986064" = "FuelSideIndicator";
    "2694448564" = "modmanager";
    "2685168362" = "MoreDescriptionForTraits";
    "3281755175" = "VanillaVehiclesAnimated";
    "3056538624" = "ObviousCollecting";
    "2921029369" = "SkizotsCarryableEverything";
    "2763647806" = "ClearDescriptionForMoodles";
    "2732294885" = "NamedSkillVHSTapes";
    "2991923398" = "SimpleLockpicking";
    "3401134276" = "VanillaGearExpanded";
    "2847184718" = "ProximityInventory";
    "3342191739" = "GydesTraitMagazines";
    "2627877543" = "BecomeDesensitized";
    "2894528857" = "BombsSpawnAsLoot";
    "2863949128" = "CanteensAndBottles";
    "2690908199" = "CatsFasterReadingMod";
    "3162507273" = "DigWorms";
    "3427382678" = "MoreVarietyLoot";
    "1095810873" = "RealisticDurabilities";
    "3236042638" = "ShineTogether";
    "2928660831" = "MGRS";
    "2904920097" = "FancyHandwork";
    "2710167561" = "MapLegendUI";
    "2978007916" = "BreakingIn";
    "2809204984" = "BecomeBrave";
    "2680473910" = "TheWorkshop";
    "2786499395" = "noirrsling";
    "2757712197" = "VehicleRepairOverhaul"
	"2169435993" = "modoptions"
}

# Step 1.2: Define Key Locations
$workingDirectory = $PSScriptRoot # The folder where this script is located
$steamCmdDirectory = Join-Path -Path $workingDirectory -ChildPath "steamcmd"
$finalDestinationDirectory = Join-Path -Path $env:USERPROFILE -ChildPath "Zomboid\mods"

Write-Host "[INFO] Working Directory: $workingDirectory"
Write-Host "[INFO] Temporary Directory: $steamCmdDirectory"
Write-Host "[INFO] Final Destination: $finalDestinationDirectory"

# Create directories if they don't exist
if (-not (Test-Path -Path $steamCmdDirectory)) { New-Item -Path $steamCmdDirectory -ItemType Directory | Out-Null }
if (-not (Test-Path -Path $finalDestinationDirectory)) { New-Item -Path $finalDestinationDirectory -ItemType Directory | Out-Null }

# Step 1.3: Enforce a Clean State
$oldModContentPath = Join-Path -Path $steamCmdDirectory -ChildPath "steamapps\workshop\content\$zomboidAppID"
if (Test-Path -Path $oldModContentPath) {
    Write-Host "[INFO] Found old mod downloads. Cleaning temporary directory..." -ForegroundColor Cyan
    Remove-Item -Path $oldModContentPath -Recurse -Force
}

# Step 1.4: Verify Prerequisite Tool
$steamCmdExePath = Join-Path -Path $steamCmdDirectory -ChildPath "steamcmd.exe"
if (-not (Test-Path -Path $steamCmdExePath)) {
    Write-Host "[INFO] SteamCMD not found. Downloading..." -ForegroundColor Cyan
    $zipPath = Join-Path -Path $steamCmdDirectory -ChildPath "steamcmd.zip"
    Invoke-WebRequest -Uri "https://steamcdn-a.akamaihd.net/client/installer/steamcmd.zip" -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath $steamCmdDirectory -Force
    Remove-Item -Path $zipPath
    Write-Host "[INFO] SteamCMD downloaded and extracted." -ForegroundColor Green
}

# ===================================================================================
# PHASE 2: EXECUTION - DOWNLOADING MODS
# ===================================================================================
Write-Host "`nPHASE 2: DOWNLOADING MODS" -ForegroundColor Yellow
$downloadedItems = New-Object System.Collections.ArrayList

foreach ($numericID in $numericIDList) {
    # Step 2.2: Perform Conditional "Skip" Check
    $textID = $textIDMap[$numericID]
    $finalModPath = Join-Path -Path $finalDestinationDirectory -ChildPath $textID
    
    if (Test-Path -Path $finalModPath) {
        Write-Host "[SKIP] Mod '$textID' already exists in final destination." -ForegroundColor Gray
    } else {
        # Step 2.3: Execute SteamCMD
        Write-Host "[DOWNLOAD] Mod '$textID' ($numericID) not found. Downloading..." -ForegroundColor Cyan
        $arguments = "+force_install_dir `"$steamCmdDirectory`" +login anonymous +workshop_download_item $zomboidAppID $numericID +quit"
        Start-Process -FilePath $steamCmdExePath -ArgumentList $arguments -Wait -NoNewWindow
        $null = $downloadedItems.Add($numericID)
    }
}

# ===================================================================================
# PHASE 3: EXECUTION - PROCESSING (RENAME & MOVE)
# ===================================================================================
Write-Host "`nPHASE 3: PROCESSING DOWNLOADED MODS" -ForegroundColor Yellow
$failedMods = New-Object System.Collections.ArrayList

if ($downloadedItems.Count -eq 0) {
    Write-Host "[INFO] No new mods were downloaded, skipping processing."
} else {
    # Step 3.1: Initiate Processing Loop
    $downloadedModsPath = Join-Path -Path $steamCmdDirectory -ChildPath "steamapps\workshop\content\$zomboidAppID"
    $downloadedFolders = Get-ChildItem -Path $downloadedModsPath -Directory
    
    foreach ($folder in $downloadedFolders) {
        # Step 3.2: Process Each Downloaded Folder
        Write-Host "Processing folder $($folder.Name)..."
        
        # Step 3.2.1: Locate mod.info File
        $infoFile = Get-ChildItem -Path $folder.FullName -Recurse -Filter mod.info | Select-Object -First 1
        
        if ($infoFile) {
            # Step 3.2.3 & 3.2.4: Read, Parse, and Extract Text ID
            $idLine = Get-Content -Path $infoFile.FullName | Where-Object { $_ -match '^\s*id\s*=' } | Select-Object -First 1
            
            if ($idLine -and $idLine.Contains('=')) {
                $officialTextID = ($idLine -split '=', 2)[1].Trim()
                
                # Step 3.2.6: Execute the Move/Rename Operation
                $destinationPath = Join-Path -Path $finalDestinationDirectory -ChildPath $officialTextID
                
                # --- THIS IS THE FIX ---
                # We are now moving the folder that CONTAINS mod.info, not its parent.
                $sourceFolderToMove = $infoFile.Directory.FullName
                
                Write-Host "  - Found ID '$officialTextID'. Moving correct folder to destination." -ForegroundColor Green
                Move-Item -Path $sourceFolderToMove -Destination $destinationPath -Force
            } else {
                # Step 3.2.5: Handle "ID Not Found" Error
                Write-Host "  - [ERROR] Could not read a valid 'id=value' line from $($infoFile.FullName)" -ForegroundColor Red
                $null = $failedMods.Add($folder.Name)
            }
        } else {
            # Step 3.2.2: Handle "Not Found" Error
            Write-Host "  - [ERROR] mod.info NOT FOUND in folder $($folder.Name)." -ForegroundColor Red
            $null = $failedMods.Add($folder.Name)
        }
    }
}

# ===================================================================================
# PHASE 4: VERIFICATION AND COMPLETION
# ===================================================================================
Write-Host "`nPHASE 4: VERIFICATION AND COMPLETION" -ForegroundColor Yellow

if ($failedMods.Count -gt 0) {
    Write-Host "Process completed with errors." -ForegroundColor Red
    Write-Host "The following mods could not be processed:" -ForegroundColor Red
    foreach ($failed in $failedMods) {
        Write-Host "- $failed" -ForegroundColor Red
    }
} else {
    Write-Host "Process completed successfully. All mods are in place." -ForegroundColor Green
}

Write-Host "`nPress Enter to exit."
Read-Host