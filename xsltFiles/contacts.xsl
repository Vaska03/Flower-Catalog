<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <title>Контакти</title>
      </head>
      <body style="background-color: #ffc0cb; font-family: Arial, sans-serif; padding: 20px;">
        <h1 style="color: #4b0082; text-align: center;">Контакти</h1>
        
        <xsl:for-each select="contacts/contact">
          <div style="background-color: #ffffff; border: 2px solid #4b0082; border-radius: 12px; padding: 20px; margin: 20px auto; width: 60%;">
            
            <h2 style="color: #8b0000;"><xsl:value-of select="name"/></h2>
            
            <p>
              <strong>Email:</strong> 
              <a href="mailto:{email}" style="color: #1e90ff; text-decoration: none;">
                <xsl:value-of select="email"/>
              </a>
            </p>
            
            <p>
              <strong>Телефон:</strong> 
              <span style="color: #228b22;"><xsl:value-of select="phone"/></span>
            </p>
            
            <p style="color: #555555; line-height: 1.5;">
              <xsl:value-of select="description"/>
            </p>
            
          </div>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
