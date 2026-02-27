xquery version "3.1";

<planets>
{
    for $planet in doc("NASA.html")//*:div[*:ul]
    return
        <planet>
            <name>{ normalize-space($planet//*:h2[1]) }</name>
            <image>{ string($planet//*:img[1]/@src) }</image>
            <size>{ normalize-space(substring-after($planet//*:li[contains(., 'Size')][1], ':')) }</size>
            <diameter>{ normalize-space(substring-after($planet//*:li[contains(., 'Diameter')][1], ':')) }</diameter>
            <surface>{ normalize-space(substring-after($planet//*:li[contains(., 'Surface')][1], ':')) }</surface>
            <atmosphere>{ normalize-space(substring-after($planet//*:li[contains(., 'Atmosphere')][1], ':')) }</atmosphere>
            <temperature>{ normalize-space(substring-after($planet//*:li[contains(., 'Temperature')][1], ':')) }</temperature>
            <rotation-around-axis>{ normalize-space(substring-after($planet//*:li[contains(., 'Rotation around axis')][1], ':')) }</rotation-around-axis>
            <rotation-around-sun>{ normalize-space(substring-after($planet//*:li[contains(., 'Rotation around Sun')][1], ':')) }</rotation-around-sun>
            <weight>{ normalize-space(substring-after($planet//*:li[contains(., 'Weight')][1], ':')) }</weight>
            <distance-from-earth>{ normalize-space(substring-after($planet//*:li[contains(., 'Distance from Earth')][1], ':')) }</distance-from-earth>
            <mean-distance-from-sun>{ normalize-space(substring-after($planet//*:li[contains(., 'Mean distance from Sun')][1], ':')) }</mean-distance-from-sun>
            <satellites>{ normalize-space(substring-after($planet//*:li[contains(., 'Satellites')][1], ':')) }</satellites>
            <rings>{ normalize-space(substring-after($planet//*:li[contains(., 'Rings')][1], ':')) }</rings>
        </planet>
}
</planets>