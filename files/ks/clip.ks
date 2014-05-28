<!DOCTYPE html
    PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN"
    "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" lang="en" xml:lang="en">
<head>
 <title>/trunk/kickstart/clip.ks - Certifiable Linux Integration Platform (CLIP) - Trac</title><link rel="start" href="/projects/clip/wiki" /><link rel="search" href="/projects/clip/search" /><link rel="help" href="/projects/clip/wiki/TracGuide" /><link rel="stylesheet" href="/projects/clip/chrome/common/css/trac.css" type="text/css" /><link rel="stylesheet" href="/projects/clip/chrome/common/css/code.css" type="text/css" /><link rel="stylesheet" href="/projects/clip/chrome/common/css/browser.css" type="text/css" /><link rel="icon" href="/projects/clip/chrome/common/tresys.ico" type="image/x-icon" /><link rel="shortcut icon" href="/projects/clip/chrome/common/tresys.ico" type="image/x-icon" /><link rel="up" href="/projects/clip/browser/trunk/kickstart" title="Parent directory" /><link rel="alternate" href="/projects/clip/browser/trunk/kickstart/clip.ks?format=raw" title="Original Format" type="text/plain" /><style type="text/css">
</style>
 <script type="text/javascript" src="/projects/clip/chrome/common/js/trac.js"></script>
</head>
<body>


<div id="banner">

<div id="header"><a id="logo" href="http://www.tresys.com/"><img src="/projects/clip/chrome/common/tresystag.png" width="300" height="60" alt="Tresys" /></a><hr /></div>

<form id="search" action="/projects/clip/search" method="get">
 <div>
  <label for="proj-search">Search:</label>
  <input type="text" id="proj-search" name="q" size="10" accesskey="f" value="" />
  <input type="submit" value="Search" />
  <input type="hidden" name="wiki" value="on" />
  <input type="hidden" name="changeset" value="on" />
  <input type="hidden" name="ticket" value="on" />
 </div>
</form>



<div id="metanav" class="nav"><ul><li class="first"><a href="/projects/clip/login">Login</a></li><li><a href="/projects/clip/settings">Settings</a></li><li><a href="/projects/clip/wiki/TracGuide" accesskey="6">Help/Guide</a></li><li><a href="/projects/clip/about">About Trac</a></li><li class="last"><a href="/projects/clip/register">Register</a></li></ul></div>
</div>

<div id="mainnav" class="nav"><ul><li class="first"><a href="/projects/clip/wiki" accesskey="1">Wiki</a></li><li><a href="/projects/clip/timeline" accesskey="2">Timeline</a></li><li><a href="/projects/clip/roadmap" accesskey="3">Roadmap</a></li><li class="active"><a href="/projects/clip/browser">Browse Source</a></li><li><a href="/projects/clip/report">View Tickets</a></li><li class="last"><a href="/projects/clip/search" accesskey="4">Search</a></li></ul></div>
<div id="main">




<div id="ctxtnav" class="nav">
 <ul>
  <li class="last"><a href="/projects/clip/log/trunk/kickstart/clip.ks">Revision Log</a></li>
 </ul>
</div>

<div id="content" class="browser">
 <h1><a class="first" title="Go to root directory" href="/projects/clip/browser/">root</a><span class="sep">/</span><a title="View trunk" href="/projects/clip/browser/trunk">trunk</a><span class="sep">/</span><a title="View kickstart" href="/projects/clip/browser/trunk/kickstart">kickstart</a><span class="sep">/</span><a title="View clip.ks" href="/projects/clip/browser/trunk/kickstart/clip.ks">clip.ks</a></h1>

 <div id="jumprev">
  <form action="" method="get"><div>
   <label for="rev">View revision:</label>
   <input type="text" id="rev" name="rev" value="18" size="4" />
  </div></form>
 </div>

 
  <table id="info" summary="Revision info"><tr>
    <th scope="row">
     Revision <a href="/projects/clip/changeset/18">18</a>
     (checked in by bwilliams, 3 hours ago)
    </th>
    <td class="message"><p>
Fix for problem with FC6 not liking inline comments <br />
</p>
</td>
   </tr></tr>
  </table>
  <div id="preview"><table class="code"><thead><tr><th class="lineno">Line</th><th class="content">&nbsp;</th></tr></thead><tbody><tr><th id="L1"><a href="#L1">1</a></th>
<td># Kickstart installation script for clip</td>
</tr><tr><th id="L2"><a href="#L2">2</a></th>
<td></td>
</tr><tr><th id="L3"><a href="#L3">3</a></th>
<td>###################</td>
</tr><tr><th id="L4"><a href="#L4">4</a></th>
<td># Command section #</td>
</tr><tr><th id="L5"><a href="#L5">5</a></th>
<td>###################</td>
</tr><tr><th id="L6"><a href="#L6">6</a></th>
<td></td>
</tr><tr><th id="L7"><a href="#L7">7</a></th>
<td>auth --enableshadow --enablemd5</td>
</tr><tr><th id="L8"><a href="#L8">8</a></th>
<td>install</td>
</tr><tr><th id="L9"><a href="#L9">9</a></th>
<td>text</td>
</tr><tr><th id="L10"><a href="#L10">10</a></th>
<td>skipx</td>
</tr><tr><th id="L11"><a href="#L11">11</a></th>
<td>rootpw password</td>
</tr><tr><th id="L12"><a href="#L12">12</a></th>
<td></td>
</tr><tr><th id="L13"><a href="#L13">13</a></th>
<td>####################</td>
</tr><tr><th id="L14"><a href="#L14">14</a></th>
<td># Packages section #</td>
</tr><tr><th id="L15"><a href="#L15">15</a></th>
<td>####################</td>
</tr><tr><th id="L16"><a href="#L16">16</a></th>
<td>%packages --resolvedeps</td>
</tr><tr><th id="L17"><a href="#L17">17</a></th>
<td>@base</td>
</tr><tr><th id="L18"><a href="#L18">18</a></th>
<td>audit</td>
</tr><tr><th id="L19"><a href="#L19">19</a></th>
<td>pam</td>
</tr><tr><th id="L20"><a href="#L20">20</a></th>
<td>pam-devel</td>
</tr><tr><th id="L21"><a href="#L21">21</a></th>
<td>python-devel</td>
</tr><tr><th id="L22"><a href="#L22">22</a></th>
<td>subversion</td>
</tr><tr><th id="L23"><a href="#L23">23</a></th>
<td>tcl&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;</td>
</tr><tr><th id="L24"><a href="#L24">24</a></th>
<td>tcl-devel</td>
</tr><tr><th id="L25"><a href="#L25">25</a></th>
<td>tk</td>
</tr><tr><th id="L26"><a href="#L26">26</a></th>
<td>tk-devel</td>
</tr><tr><th id="L27"><a href="#L27">27</a></th>
<td></td>
</tr><tr><th id="L28"><a href="#L28">28</a></th>
<td>############################</td>
</tr><tr><th id="L29"><a href="#L29">29</a></th>
<td># Pre/post install section #</td>
</tr><tr><th id="L30"><a href="#L30">30</a></th>
<td>############################</td>
</tr><tr><th id="L31"><a href="#L31">31</a></th>
<td>%post</td>
</tr><tr><th id="L32"><a href="#L32">32</a></th>
<td>#!/bin/sh</td>
</tr><tr><th id="L33"><a href="#L33">33</a></th>
<td></td>
</tr><tr><th id="L34"><a href="#L34">34</a></th>
<td># DO NOT MODIFY anything below here</td>
</tr><tr><th id="L35"><a href="#L35">35</a></th>
<td>SERVICES_REQ=&#34;atd auditd crond iptables network syslog&#34;</td>
</tr><tr><th id="L36"><a href="#L36">36</a></th>
<td></td>
</tr><tr><th id="L37"><a href="#L37">37</a></th>
<td># Deactivate all services first</td>
</tr><tr><th id="L38"><a href="#L38">38</a></th>
<td>active=`chkconfig --list | grep -i &#34;3:on&#34; | cut -d&#34; &#34; -f1`</td>
</tr><tr><th id="L39"><a href="#L39">39</a></th>
<td>echo &#34;Removing services from runlevel 3: &#34;</td>
</tr><tr><th id="L40"><a href="#L40">40</a></th>
<td>for service in $active</td>
</tr><tr><th id="L41"><a href="#L41">41</a></th>
<td>do</td>
</tr><tr><th id="L42"><a href="#L42">42</a></th>
<td>&nbsp; &nbsp; echo $service</td>
</tr><tr><th id="L43"><a href="#L43">43</a></th>
<td>&nbsp; &nbsp; `chkconfig --level 3 $service off`</td>
</tr><tr><th id="L44"><a href="#L44">44</a></th>
<td>done</td>
</tr><tr><th id="L45"><a href="#L45">45</a></th>
<td></td>
</tr><tr><th id="L46"><a href="#L46">46</a></th>
<td># Now activate only the required services</td>
</tr><tr><th id="L47"><a href="#L47">47</a></th>
<td>echo &#34;Adding required services to runlevel 3: &#34;</td>
</tr><tr><th id="L48"><a href="#L48">48</a></th>
<td>for service in $SERVICES_REQ</td>
</tr><tr><th id="L49"><a href="#L49">49</a></th>
<td>do</td>
</tr><tr><th id="L50"><a href="#L50">50</a></th>
<td>&nbsp; &nbsp; echo $service</td>
</tr><tr><th id="L51"><a href="#L51">51</a></th>
<td>&nbsp; &nbsp; `chkconfig --level 3 $service on`</td>
</tr><tr><th id="L52"><a href="#L52">52</a></th>
<td>done</td>
</tr></tbody></table>
  </div>

 <div id="help">
  <strong>Note:</strong> See <a href="/projects/clip/wiki/TracBrowser">TracBrowser</a> for help on using the browser.
 </div>

</div>
<script type="text/javascript">searchHighlight()</script>
<div id="altlinks"><h3>Download in other formats:</h3><ul><li class="first last"><a href="/projects/clip/browser/trunk/kickstart/clip.ks?format=raw">Original Format</a></li></ul></div>

</div>

<div id="footer">
 <hr />
 <p class="left">
   <!-- <font style="color: #880000;"><hr/>&copy;2007 Tresys Technology, LLC</font> -->
 </p>
 <p class="right">
  
 </p>
</div>



 </body>
</html>

