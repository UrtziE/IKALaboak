declare namespace p = "http://www.planets.org";
declare namespace h = "http://www.w3.org/1999/xhtml";
declare namespace functx = "http://www.functx.com";

declare function functx:heading () as element(head)
{
<head>

        <meta
            http-equiv="content-type"
            content="application/xhtml+xml;charset=UTF-8"/>
        <meta
            http-equiv="content-language"
            content="en"/>
         <title>Our Solar System Planets</title>  
         <meta
            name="description"
            content="Information and photos of each planet in our solar system"/>
        <meta
            name="keywords"
            content="Planets, Solar System"/>
        <meta
            name="author"
            content="Roger L. Costello"/>
        <style
            type="text/css"
            media="all">
       @import url(css/basic.css);
        </style>  

</head>

};

declare function functx:planetRendering ($planet as element(p:planet)) as element(div)
{
<div
        id="{$planet/p:name}">
        <h2>{$planet/p:name}</h2>
        <p class="image">
            <img
                src="{$planet/p:image}"
                alt="{$planet/p:name/text()} Photo"/>
        </p>
        <ul class="facts">
          <li class="size">
                        <span class="title">Size</span>:
                        {$planet/p:size/text()}
                    </li>
                    <li class="diameter">
                        <span class="title">Diameter</span>:
                       {$planet/p:diameter/text()}
                    </li>
                    <li class="surface">
                        <span class="title">Surface</span>:
                        {$planet/p:surface/text()}
                    </li>
                    <li class="atmosphere">
                        <span class="title">Atmosphere</span>:
                        {$planet/p:atmosphere/text()}
                    </li>
                    <li class="temperature">
                        <span class="title">Temperature</span>:
                        {$planet/p:temperature/text()}
                    </li>
                    <li class="rotation-around-axis">
                        <span class="title">Rotation of its axis</span>:
                        {$planet/p:rotation-around-axis/text()}
                    </li>
                    <li class="rotation-around-sun">
                        <span class="title">Rotation around the Sun</span>:
                        {$planet/p:rotation-around-sun/text()}
                    </li>
                    <li class="weight">
                        <span class="title">Your weight</span>:
                        {$planet/p:weight/text()}
                    </li>
                    <li class="distance-from-earth">
                        <span class="title">Distance from Earth</span>:
                        {$planet/p:distance-from-earth/text()}
                    </li>
                    <li class="mean-distance-from-sun">
                        <span class="title">Mean Distance from Sun</span>:
                        {$planet/p:mean-distance-from-sun/text()}
                    </li>
                    <li class="satellites">
                        <span class="title">Satellites</span>:
                        {$planet/p:satellites/text()}
                    </li>
                    <li class="rings">
                        <span class="title">Rings</span>:
                        {$planet/p:rings/text()}
                    </li>
        </ul>
    </div>
};




<h:html>
{functx:heading()}


<body>
    <h1>Our Solar System Planets</h1>
    <p>There are eight planets in our solar system including Earth. So far, no life as we know it exists on any planet other than our own.</p>

    <div id="planets">
      {
         for $i in doc("planets.xml")//p:planet
         return functx:planetRendering($i)
        }
     </div>

</body>
</h:html>