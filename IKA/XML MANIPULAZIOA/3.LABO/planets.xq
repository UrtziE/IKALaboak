xquery version "3.1";
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">


<head>
    <meta http-equiv="content-type" content="application/xhtml+xml;charset=UTF-8" />
    <meta http-equiv="content-language" content="en" />
    <title>Our Solar System Planets</title>
    <meta name="description" content="Information and photos of each planet in our solar system" />
    <meta name="keywords" content="Planets, Solar System" />
    <meta name="author" content="Roger L. Costello" />
  <style type="text/css" media="all">
        /* <![CDATA[ */
        @import url(css/basic.css);
        /* ]]> */
    </style>
</head>
<body>

    <h1>Our Solar System Planets</h1>

    <p>There are eight planets in our solar system including Earth. So far, no life as we know it exists on any planet other than our own.</p>

    <div id="planets">
    {for $planet in doc("planets.xml")//*:planet
       return
            <div id="{ $planet/*:name/text() }">
                <h2>{$planet/*:name/text()}</h2>
                <p class="image"><img src="{$planet/*:image}" alt="{$planet/*:name/text()} Photo" /></p>
                <ul class="facts">
                    <li class="size">
                        <span class="title">Size</span>:
                        {$planet/*:size/text()}
                    </li>
                    <li class="diameter">
                        <span class="title">Diameter</span>:
                       {$planet/*:diameter/text()}
                    </li>
                    <li class="surface">
                        <span class="title">Surface</span>:
                        {$planet/*:surface/text()}
                    </li>
                    <li class="atmosphere">
                        <span class="title">Atmosphere</span>:
                        {$planet/*:atmosphere/text()}
                    </li>
                    <li class="temperature">
                        <span class="title">Temperature</span>:
                        {$planet/*:temperature/text()}
                    </li>
                    <li class="rotation-around-axis">
                        <span class="title">Rotation of its axis</span>:
                        {$planet/*:rotation-around-axis/text()}
                    </li>
                    <li class="rotation-around-sun">
                        <span class="title">Rotation around the Sun</span>:
                        {$planet/*:rotation-around-sun/text()}
                    </li>
                    <li class="weight">
                        <span class="title">Your weight</span>:
                        {$planet/*:weight/text()}
                    </li>
                    <li class="distance-from-earth">
                        <span class="title">Distance from Earth</span>:
                        {$planet/*:distance-from-earth/text()}
                    </li>
                    <li class="mean-distance-from-sun">
                        <span class="title">Mean Distance from Sun</span>:
                        {$planet/*:mean-distance-from-sun/text()}
                    </li>
                    <li class="satellites">
                        <span class="title">Satellites</span>:
                        {$planet/*:satellites/text()}
                    </li>
                    <li class="rings">
                        <span class="title">Rings</span>:
                        {$planet/*:rings/text()}
                    </li>
                </ul>
           </div>
    }
    </div>
</body>
</html>
