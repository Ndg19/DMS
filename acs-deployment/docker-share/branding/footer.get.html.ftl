<@markup id="css" >
   <#-- CSS Dependencies -->
   <@link href="${url.context}/res/modules/about-share.css" group="footer"/>
   <@link href="${url.context}/res/components/footer/footer.css" group="footer"/>
</@>

<@markup id="js">
   <@script src="${url.context}/res/modules/about-share.js" group="footer"/>
</@>

<@markup id="widgets">
   <@createWidgets/>
</@>

<@markup id="html">
   <@uniqueIdDiv>
      <#assign fc=config.scoped["Edition"]["footer"]>

      <div class="footer ${fc.getChildValue("css-class")!"footer-com"}">
         <span class="copyright">
            
            <!-- Footer Logo (now MESOB Center logo) -->
            <a href="#">
              <img src="${url.context}/res/components/images/${fc.getChildValue("logo")!"alfresco-logo.svg"}"
                alt="${fc.getChildValue("alt-text")!"MESOB Center"}" border="0"/>
                </a>

            <!-- Licensed To — Keep logic but replace Alfresco wording -->
            <#if licenseHolder != "" && licenseHolder != "UNKNOWN">
               <span class="licenseHolder">Licensed to ${licenseHolder}</span><br>
            </#if>

            <!--CUSTOM MESOB CENTER FOOTER TEXT -->
            <span>
               Supplied free by MESOB Center. For support, contact support@mesob.com.<br/>
               Copyright © 2025 MESOB Center. All rights reserved.
            </span>
         </span>
      </div>
   </@uniqueIdDiv>
</@markup>
