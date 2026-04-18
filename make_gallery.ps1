$files = Get-ChildItem -Include "*.jpg","*.jpeg","*.png","*.gif","*.webp"
$html = @"
<!DOCTYPE html>
<html>
<head>
    <title>Property Inspection Photos</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f0f0; margin: 20px; }
        h1 { text-align: center; }
        .gallery { display: flex; flex-wrap: wrap; justify-content: center; gap: 10px; }
        .gallery img { width: 300px; height: auto; border: 2px solid #ccc; background: white; padding: 5px; cursor: pointer; }
        .gallery img:hover { opacity: 0.8; }
        .modal { display: none; position: fixed; z-index: 1; padding-top: 50px; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.9); }
        .modal img { margin: auto; display: block; max-width: 90%; max-height: 90%; }
        .close { position: absolute; top: 15px; right: 35px; color: #fff; font-size: 40px; cursor: pointer; }
    </style>
</head>
<body>
    <h1>Inspection Photos</h1>
    <div class="gallery">
"@

foreach ($file in $files) {
    $name = $file.Name
    $html += "        <img src=`"$name`" alt=`"$name`" onclick=`"openModal(this.src)`">`n"
}

$html += @"
    </div>
    <div id="modal" class="modal" onclick="closeModal()">
        <span class="close">&times;</span>
        <img id="modalImg">
    </div>
    <script>
        function openModal(src) {
            document.getElementById('modal').style.display = 'block';
            document.getElementById('modalImg').src = src;
        }
        function closeModal() {
            document.getElementById('modal').style.display = 'none';
        }
    </script>
</body>
</html>
"@

$html | Out-File -FilePath "index.html" -Encoding UTF8
Write-Host "Done! Created index.html with $($files.Count) images."