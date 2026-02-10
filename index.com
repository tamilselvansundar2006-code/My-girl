<!DOCTYPE html>
<html>
<head>
  <title>For You 💗</title>
  <style>
    body { text-align:center; font-family:Arial; margin-top:100px; background-color:#ffe6f0; }
    .heart { font-size:80px; cursor:pointer; transition: transform 0.2s; }
    .heart:hover { transform: scale(1.2); }
    video { display:none; width:80%; max-width:500px; margin-top:20px; border-radius:10px; }
  </style>
</head>
<body>
  <h1>I have one thing for you 💗</h1>
  <div class="heart" onclick="playVideo()">💗</div>
  <video id="myVideo" controls>
    <source src="YOUR_VIDEO_LINK_HERE.mp4" type="video/mp4">
  </video>

  <script>
    function playVideo() {
      var vid = document.getElementById("myVideo");
      vid.style.display = "block";
      vid.play();
    }
  </script>
</body>
</html>
