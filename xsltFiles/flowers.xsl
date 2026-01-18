<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title><xsl:value-of select="catalog/info/title"/></title>
        <style>
          body {
            font-family: Arial, sans-serif;
            background-color: #ffe6f0;
            margin: 0;
            padding: 20px;
            color: #2f2f2f;
          }

          header {
            text-align: center;
            margin-bottom: 40px;
          }

          header h1 {
            color: #b30059;
            margin-bottom: 20px;
          }

          header p {
            max-width: 800px;
            margin: 0 auto 20px auto;
            line-height: 1.6em;
            text-align: center;
            text-indent: 30px;
          }

          .flower-card {
            display: flex;
            align-items: flex-start;
            background-color: #fff0f5;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
          }

          .flower-card img {
            width: 250px;
            height: 300px;
            object-fit: cover;
            border-radius: 10px;
            margin-right: 20px;
          }

          .flower-info {
            display: flex;
            flex-direction: column;
            flex: 1;
          }

          .flower-info h2 {
            margin-top: 0;
            color: #b30059;
            text-align: center;
          }

          .flower-info div {
            margin: 4px 0;
          }

          .flower-info .label {
            font-weight: bold;
          }

          .video-link {
            margin-top: 10px;
            display: block;
            padding: 6px 12px;
            background-color: #ff66a3;
            color: white;
            border-radius: 5px;
            text-decoration: none;
            text-align: center;
            transition: 0.2s;
            max-width: 150px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-left: auto;
            margin-right: auto;
          }

          .video-link:hover {
            background-color: #b30059;
          }
        </style>
      </head>
      <body>
        <header>
          <h1><xsl:value-of select="catalog/info/title"/></h1>
          <xsl:variable name="desc" select="catalog/info/description"/>
          <p>
            <xsl:value-of select="$desc"/>
          </p>
        </header>

        <main>
          <xsl:for-each select="catalog/flowers/*">
            <div class="flower-card">
              <img>
                <xsl:attribute name="src">
                  <xsl:value-of select="image/img/@src"/>
                </xsl:attribute>
                <xsl:attribute name="alt">
                  <xsl:value-of select="name"/>
                </xsl:attribute>
              </img>
              <div class="flower-info">
                <h2><xsl:value-of select="name"/></h2>
                <div><span class="label">Латинско име:</span> <xsl:value-of select="latinName"/></div>
                <div><span class="label">Цвят:</span> <xsl:value-of select="color"/></div>
                <div><span class="label">Цъфтеж:</span> <xsl:value-of select="bloomingPeriod"/></div>
                <div><span class="label">Аромат:</span> <xsl:value-of select="fragance"/></div>
                <div><span class="label">Височина:</span> <xsl:value-of select="height"/></div>
                <div><span class="label">Произход:</span> <xsl:value-of select="origin"/></div>
                <div><span class="label">Интересен факт:</span> <xsl:value-of select="interestingFact"/></div>
                <a class="video-link" href="{link}" target="_blank">Видео</a>
              </div>
            </div>
          </xsl:for-each>
        </main>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
