<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:param name="teacher" select="'Борисов И.О.'"/>
    <xsl:param name="keyword" select="'XML'"/>
    <xsl:param name="keyword2" select="'XSLT'"/>
    <xsl:key name="coursesByTeacher" match="course" use="teachers/teacher"/>
    <xsl:key name="coursesByKeyword" match="course" use="keywords/keyword"/>

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Наши курсы</title>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
            </head>
            <body>
                <h1>Наши курсы</h1>
                <h3>Курсы, которые читает <xsl:value-of select="$teacher"/></h3>
                <ul>
                    <xsl:for-each select="key('coursesByTeacher', $teacher)">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>
                <h3>Курсы, которые используют <xsl:value-of select="$keyword"/></h3>
                <ul>
                    <xsl:for-each select="key('coursesByKeyword', $keyword)">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>
                <h3>
                    Курсы, которые читает <xsl:value-of select="$teacher"/>
                    и в которых есть тема <xsl:value-of select="$keyword2"/>
                </h3>
                <ul>
                    <xsl:for-each select="key('coursesByTeacher', $teacher)
                                          [keywords/keyword = $keyword2]">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>