import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtWebEngine
import Qt.labs.settings

ApplicationWindow {
  id: win
  visible: true
  width: 390
  height: 780
  minimumWidth: 320
  minimumHeight: 480
  title: "Lumen"
  color: "#090b10"
  background: Rectangle { anchors.fill: parent; color: "#090b10" }

  readonly property color bgBase: "#090b10"
  readonly property color bgSurface: "#111520"
  readonly property color bgCard: "#171c2b"
  readonly property color bgCardHover: "#21283c"
  readonly property color bgBorder: "#252e44"
  readonly property color textPrimary: "#f1f5f9"
  readonly property color textSecondary: "#94a3b8"
  readonly property color textMuted: "#64748b"
  readonly property color privateAccent: "#c084fc"
  readonly property color privateCard: "#1b1428"
  readonly property color dangerColor: "#f28b82"
  readonly property color musicColor: "#34d399"
  readonly property color pictureColor: "#f472b6"
  readonly property color docColor: "#fbbf24"

  readonly property var ico: ({
    back:        "<path d='M15 18l-6-6 6-6'/>",
    forward:     "<path d='M9 18l6-6-6-6'/>",
    home:        "<path d='M3 10.5L12 3l9 7.5'/><path d='M5 9.5V19a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V9.5'/><path d='M9.5 21v-6a2.5 2.5 0 0 1 5 0v6'/>",
    refresh:     "<path d='M21 12a9 9 0 1 1-2.6-6.36'/><path d='M21 3v5.5h-5.5'/>",
    close:       "<path d='M18 6L6 18'/><path d='M6 6l12 12'/>",
    plus:        "<path d='M12 5v14'/><path d='M5 12h14'/>",
    minus:       "<path d='M5 12h14'/>",
    search:      "<circle cx='11' cy='11' r='7'/><path d='M20 20l-3.8-3.8'/>",
    qrScan:      "<path d='M4 8V5.5A1.5 1.5 0 0 1 5.5 4H8'/><path d='M16 4h2.5A1.5 1.5 0 0 1 20 5.5V8'/><path d='M20 16v2.5a1.5 1.5 0 0 1-1.5 1.5H16'/><path d='M8 20H5.5A1.5 1.5 0 0 1 4 18.5V16'/><path d='M7 12h10'/><rect x='7.5' y='7.5' width='3' height='3' rx='0.6'/><rect x='13.5' y='7.5' width='3' height='3' rx='0.6'/><rect x='7.5' y='13.5' width='3' height='3' rx='0.6'/>",
    torch:       "<path d='M13 2L4 14h7l-1 8 10-12h-7l0-8z'/>",
    switchCam:   "<path d='M20 7h-3l-2-2H9L7 7H4a2 2 0 0 0-2 2v9a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V9a2 2 0 0 0-2-2z'/><path d='M9.5 13a2.5 2.5 0 0 1 4.2-1.8'/><path d='M14.5 13a2.5 2.5 0 0 1-4.2 1.8'/>",
    lock:        "<rect x='5' y='11' width='14' height='10' rx='3'/><path d='M8 11V7.5a4 4 0 0 1 8 0V11'/>",
    alert:       "<path d='M12 3l9 16H3l9-16z'/><path d='M12 9.5v4'/><circle cx='12' cy='16' r='0.8' fill='currentColor' stroke='none'/>",
    shield:      "<path d='M12 2.8l7.5 3.2v5.4c0 4.7-3.2 8.7-7.5 9.8-4.3-1.1-7.5-5.1-7.5-9.8V6L12 2.8z'/><path d='M9.2 12.2l2 2 3.8-4'/>",
    incognito:   "<path d='M3 11h18'/><path d='M6 11l1.8-5.3A1.8 1.8 0 0 1 9.5 4.5h5a1.8 1.8 0 0 1 1.7 1.2L18 11'/><circle cx='8' cy='16.5' r='3'/><circle cx='16' cy='16.5' r='3'/><path d='M11 16.5h2'/>",
    dots:        "<circle cx='12' cy='5.5' r='1.6'/><circle cx='12' cy='12' r='1.6'/><circle cx='12' cy='18.5' r='1.6'/>",
    star:        "<path d='M12 3l2.5 5.3 5.8.7-4.3 4 1.1 5.7L12 16l-5.1 2.7 1.1-5.7-4.3-4 5.8-.7L12 3z'/>",
    clock:       "<circle cx='12' cy='12' r='9'/><path d='M12 7v5l3.2 2'/>",
    download:    "<path d='M12 4v11'/><path d='M7.5 11.5L12 16l4.5-4.5'/><path d='M5 20h14'/>",
    music:       "<path d='M9 18V5l11-2v13'/><circle cx='6' cy='18' r='2.8'/><circle cx='17' cy='16' r='2.8'/>",
    image:       "<rect x='3' y='4' width='18' height='16' rx='3'/><circle cx='8.5' cy='9' r='1.5'/><path d='M21 15l-4.5-4.5L6 20'/>",
    book:        "<path d='M2 5.5A2.5 2.5 0 0 1 4.5 3H12v17H4.5A2.5 2.5 0 0 0 2 22V5.5z'/><path d='M22 5.5A2.5 2.5 0 0 0 19.5 3H12v17h7.5A2.5 2.5 0 0 1 22 22V5.5z'/>",
    moon:        "<path d='M20.5 14.2A8.5 8.5 0 0 1 9.8 3.5a8.5 8.5 0 1 0 10.7 10.7z'/>",
    desktop:     "<rect x='2.5' y='3.5' width='19' height='13' rx='2.5'/><path d='M8 20.5h8'/><path d='M12 16.5v4'/>",
    copy:        "<rect x='9' y='9' width='11' height='11' rx='2.5'/><path d='M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1'/>",
    paste:       "<path d='M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2'/><rect x='8' y='2' width='8' height='4' rx='1.2'/>",
    settings:    "<circle cx='12' cy='12' r='3'/><path d='M12 2.5v2.2M12 19.3v2.2M4.9 4.9l1.6 1.6M17.5 17.5l1.6 1.6M2.5 12h2.2M19.3 12h2.2M4.9 19.1l1.6-1.6M17.5 6.5l1.6-1.6'/>",
    globe:       "<circle cx='12' cy='12' r='9'/><path d='M3.5 9.5h17M3.5 14.5h17'/><path d='M12 3a13.5 13.5 0 0 1 0 18 13.5 13.5 0 0 1 0-18z'/>",
    file:        "<path d='M14 2.5H7a2.5 2.5 0 0 0-2.5 2.5v14A2.5 2.5 0 0 0 7 21.5h10a2.5 2.5 0 0 0 2.5-2.5V8L14 2.5z'/><path d='M14 2.5V8h5.5'/>",
    volume:      "<path d='M11 5L6 9H2v6h4l5 4V5z'/><path d='M15.5 8.5a5 5 0 0 1 0 7'/><path d='M18.5 6a8.5 8.5 0 0 1 0 12'/>",
    mute:        "<path d='M11 5L6 9H2v6h4l5 4V5z'/><path d='M22 9.5l-5 5'/><path d='M17 9.5l5 5'/>",
    arrowUp:     "<path d='M12 19V5'/><path d='M6 11l6-6 6 6'/>",
    arrowRight:  "<path d='M5 12h14'/><path d='M13 6l6 6-6 6'/>",
    chevronUp:   "<path d='M18 15l-6-6-6 6'/>",
    chevronDown: "<path d='M6 9l6 6 6-6'/>",
    snowflake:   "<path d='M12 3v18M3 12h18M5.6 5.6l12.8 12.8M18.4 5.6L5.6 18.4'/>",
    external:    "<path d='M18 13v5.5a2 2 0 0 1-2 2H5.5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2H11'/><path d='M15 3.5h5.5V9'/><path d='M10.5 13.5l10-10'/>",
    undo:        "<path d='M3.5 8v5.5H9'/><path d='M20.5 17A8.5 8.5 0 0 0 4 11l-.5 2.5'/>",
    play:        "<polygon points='7 4.5 19.5 12 7 19.5 7 4.5'/>",
    pause:       "<rect x='6.5' y='4.5' width='4' height='15' rx='1'/><rect x='13.5' y='4.5' width='4' height='15' rx='1'/>",
    key:         "<circle cx='7.5' cy='15.5' r='4'/><path d='M10.5 12.5L20 3'/><path d='M17 6l2.5 2.5'/><path d='M14.5 8.5l2 2'/>"
  })

  readonly property real rawDensityScale: {
    var pd = Screen.pixelDensity || 0
    var dpr = Screen.devicePixelRatio || 1.0
    var minScreen = Math.min(Screen.width || win.width, Screen.height || win.height)
    var isPortraitPhone = (Screen.height || win.height) > (Screen.width || win.width)
    if (pd > 8.2) return Math.max(1.0, Math.min(3.75, pd / 6.3))
    if (dpr <= 1.15 && isPortraitPhone && minScreen >= 700) return Math.max(1.0, Math.min(3.5, minScreen / 390.0))
    return 1.0
  }
  readonly property real uiScale: rawDensityScale * (appSettings.uiScale > 0 ? appSettings.uiScale : 1.0)
  function dp(v) { return Math.round(v * uiScale) }
  readonly property real webAutoScale: (appSettings.autoWebZoom && (Screen.devicePixelRatio || 1.0) <= 1.15 && rawDensityScale > 1.35) ? rawDensityScale : 1.0
  readonly property real effectivePageZoom: Math.max(0.5, Math.min(3.5, appSettings.pageZoom * webAutoScale))
  readonly property real touchSize: dp(46)
  readonly property real barHeight: dp(62)
  readonly property real fontXS: dp(11)
  readonly property real fontS: dp(13)
  readonly property real fontM: dp(15)
  readonly property real fontL: dp(17)
  readonly property real fontXL: dp(21)
  readonly property real fontGreeting: dp(25)

  property bool showingHome: true
  property bool addressEditMode: false
  property bool searchPickerOpen: false
  property bool toolbarHidden: false
  property int activeTabIndex: 0
  property int nextTabUid: 2
  property int tabUseSeq: 2
  property int grabbingTabUid: -1
  property bool isFullscreen: false
  property bool findBarVisible: false
  property string findQuery: ""
  property int findActiveMatch: 0
  property int findMatchCount: 0
  property bool desktopMode: false
  property bool forceDark: false
  property int currentBlockedCount: 0

  property string qrScanResult: ""
  property string qrScanFormat: ""

  property var downloads: []
  property var downloadRequests: ({})
  property int nextDownloadId: 1
  property var closedTabsHistory: []

  property var pendingSaveCred: null
  property bool showPasswordHelper: false
  property string pwHelperHost: ""
  property bool pwHelperIsNew: false

  property var pendingJsDialog: null
  property var pendingCertError: null
  property string pendingPermOrigin: ""
  property int pendingPermFeature: -1
  property var pendingPermView: null
  property string contextLinkUrl: ""
  property string contextMediaUrl: ""
  property bool contextIsImage: false
  property bool contextIsMedia: false
  property string contextSelectedText: ""

  property string editingOriginalUrl: ""
  property string pendingSiteIconUrl: ""
  property var shortcutMenuTarget: null

  readonly property string mobileUA: "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Mobile Safari/537.36"
  readonly property string desktopUA: "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36"

  Settings {
    id: appSettings
    fileName: lumenBridge.settingsFilePath()
    property var bookmarks: []
    property var history: []
    property var customSites: []
    property var savedLogins: []
    property string searchEngine: "DuckDuckGo"
    property real pageZoom: 1.0
    property real uiScale: 0.0
    property bool autoWebZoom: true
    property bool readerMode: false
    property string readerTheme: "sepia"
    property int readerFontSize: 18
    property bool hideScrollBars: true
    property string accentColor: "#8fa8ff"
    property bool restoreSession: true
    property bool blockTrackers: true
    property bool forceHttps: true
    property bool jsEnabled: true
    property bool savePasswords: true
    property bool sortFolders: true
    property bool memorySaver: true
    property string lastSession: "[]"
    property bool showGreeting: true
    property bool denseTiles: false
    property bool openInNewTab: false
    property bool alwaysShowToolbar: false
    property bool showHomeShortcuts: true
    property bool showHomeBookmarks: true
    property bool showHomeHistory: true
    property bool clearDataOnExit: false
  }

  function syncSettingsNow() {
    try { appSettings.sync() } catch (e) {}
  }

  WebEngineProfile {
    id: mainProfile
    storageName: "lumen_main"
    offTheRecord: false
    // Explicit paths so cookies / localStorage / session survive app restart on Ubuntu Touch
    persistentStoragePath: lumenBridge.profileStoragePath() + "/QtWebEngine/lumen_main"
    cachePath: lumenBridge.profileCachePath() + "/QtWebEngine/lumen_main"
    httpCacheType: WebEngineProfile.DiskHttpCache
    httpCacheMaximumSize: 134217728
    httpAcceptLanguage: "ru-RU,ru;q=0.9,en-US;q=0.8,en;q=0.7"
    httpUserAgent: win.desktopMode ? win.desktopUA : win.mobileUA
    persistentCookiesPolicy: WebEngineProfile.ForcePersistentCookies
    onDownloadRequested: function(download) { win.handleDownloadRequested(download) }
  }

  WebEngineProfile {
    id: privateProfile
    offTheRecord: true
    httpCacheType: WebEngineProfile.MemoryHttpCache
    httpAcceptLanguage: "ru-RU,ru;q=0.9,en-US;q=0.8,en;q=0.7"
    httpUserAgent: win.desktopMode ? win.desktopUA : win.mobileUA
    persistentCookiesPolicy: WebEngineProfile.NoPersistentCookies
    onDownloadRequested: function(download) { win.handleDownloadRequested(download) }
  }

  function installStealthScripts(profile) {
    try {
      if (typeof WebEngine === "undefined" || typeof WebEngine.script !== "function") return
      var s = WebEngine.script()
      s.name = "lumen_stealth"
      s.injectionPoint = WebEngineScript.DocumentCreation
      s.worldId = WebEngineScript.MainWorld
      s.runsOnSubFrames = true
      s.sourceCode = "(function(){try{"
        + "Object.defineProperty(Navigator.prototype,'webdriver',{get:function(){return false;},configurable:true});"
        + "Object.defineProperty(Navigator.prototype,'languages',{get:function(){return ['ru-RU','ru','en-US','en'];},configurable:true});"
        + "Object.defineProperty(Navigator.prototype,'vendor',{get:function(){return 'Google Inc.';},configurable:true});"
        + "Object.defineProperty(Navigator.prototype,'hardwareConcurrency',{get:function(){return 4;},configurable:true});"
        + "if(!window.chrome){window.chrome={runtime:{},app:{isInstalled:false},csi:function(){return {};},loadTimes:function(){return {};}};}"
        + "}catch(e){}})();"
      profile.userScripts.insert(s)
    } catch (e) { console.warn("stealth script:", e) }
  }

  TextEdit {
    id: clipboardHelper
    width: 0
    height: 0
    opacity: 0
    focus: false
  }

  function copyToClipboard(str) {
    clipboardHelper.text = str || ""
    clipboardHelper.selectAll()
    clipboardHelper.copy()
  }

  function cleanTrackingParams(u) {
    if (!u) return ""
    var qIdx = u.indexOf("?")
    if (qIdx < 0) return u
    var base = u.substring(0, qIdx)
    var hashIdx = u.indexOf("#", qIdx)
    var hash = hashIdx >= 0 ? u.substring(hashIdx) : ""
    var query = hashIdx >= 0 ? u.substring(qIdx + 1, hashIdx) : u.substring(qIdx + 1)
    var parts = query.split("&"), kept = []
    for (var i = 0; i < parts.length; ++i) {
      var k = parts[i].split("=")[0].toLowerCase()
      if (/^(utm_|fbclid$|yclid$|ysclid$|gclid$|_openstat$|mc_cid$|mc_eid$)/.test(k)) continue
      if (parts[i].length > 0) kept.push(parts[i])
    }
    return base + (kept.length ? ("?" + kept.join("&")) : "") + hash
  }

  function copyCurrentUrl() {
    var u = currentTab().url
    if (!u || u === "about:blank") return
    var clean = cleanTrackingParams(u)
    copyToClipboard(clean)
    showToast(clean.length < u.length ? "Чистая ссылка скопирована" : "Ссылка скопирована")
  }

  function hostFromUrl(u) {
    if (!u || u === "about:blank") return ""
    var m = u.match(/^[a-zA-Z]+:\/\/([^\/?#]+)/)
    return m ? m[1].replace(/^www\./, "") : u
  }

  function displayUrl(u) {
    if (!u || u === "about:blank") return ""
    return u.replace(/^https?:\/\/(www\.)?/, "").replace(/\/$/, "")
  }

  function domainColor(u) {
    var h = hostFromUrl(u)
    if (!h) return appSettings.accentColor
    var palette = ["#8fa8ff", "#5eead4", "#fb923c", "#f472b6", "#a78bfa", "#60a5fa", "#34d399", "#fbbf24"]
    var sum = 0
    for (var i = 0; i < h.length; ++i) sum = (sum * 31 + h.charCodeAt(i)) % 997
    return palette[sum % palette.length]
  }

  function searchEngineDomain(name) {
    switch (name) {
    case "Google":    return "google.com"
    case "Bing":      return "bing.com"
    case "Yandex":    return "yandex.ru"
    case "Startpage": return "startpage.com"
    case "Wikipedia": return "ru.wikipedia.org"
    default:          return "duckduckgo.com"
    }
  }

  function searchEngineIcon(name) {
    return "https://icons.duckduckgo.com/ip3/" + searchEngineDomain(name) + ".ico"
  }

  function findLoginForHost(host) {
    if (!host) return null
    var h = host.toLowerCase().replace(/^www\./, "")
    var list = appSettings.savedLogins || []
    for (var i = 0; i < list.length; ++i)
      if ((list[i].host || "").toLowerCase() === h) return list[i]
    return null
  }

  function saveLoginCredential(host, username, password) {
    if (!host || !password) return
    var h = host.toLowerCase().replace(/^www\./, "")
    var list = (appSettings.savedLogins || []).slice(0)
    for (var i = 0; i < list.length; ++i) {
      if (list[i].host === h && list[i].username === username) {
        list[i] = { host: h, username: username, password: password, updated: Date.now() }
        appSettings.savedLogins = list
        syncSettingsNow()
        showToast("Пароль обновлён")
        return
      }
    }
    list.unshift({ host: h, username: username || "", password: password, updated: Date.now() })
    appSettings.savedLogins = list
    syncSettingsNow()
    showToast("Вход сохранён для " + h)
  }

  function removeSavedLogin(host, username) {
    var list = (appSettings.savedLogins || []).slice(0)
    for (var i = list.length - 1; i >= 0; --i)
      if (list[i].host === host && list[i].username === username) list.splice(i, 1)
    appSettings.savedLogins = list
    syncSettingsNow()
  }

  function generateStrongPassword() {
    var lower = "abcdefghjkmnpqrstuvwxyz", upper = "ABCDEFGHJKLMNPQRSTUVWXYZ", digits = "23456789", symbols = "!@#$%&*-_"
    var all = lower + upper + digits + symbols
    var chars = [
      lower.charAt(Math.floor(Math.random() * lower.length)),
      upper.charAt(Math.floor(Math.random() * upper.length)),
      digits.charAt(Math.floor(Math.random() * digits.length)),
      symbols.charAt(Math.floor(Math.random() * symbols.length))
    ]
    while (chars.length < 16) chars.push(all.charAt(Math.floor(Math.random() * all.length)))
    for (var i = chars.length - 1; i > 0; --i) {
      var j = Math.floor(Math.random() * (i + 1))
      var tmp = chars[i]; chars[i] = chars[j]; chars[j] = tmp
    }
    return chars.join("")
  }

  function fillSavedPasswordOnPage() {
    if (!activeView() || showingHome) return
    var cred = findLoginForHost(hostFromUrl(currentTab().url))
    if (!cred) return
    var uJson = JSON.stringify(cred.username || "")
    var pJson = JSON.stringify(cred.password || "")
    var js = "(function(){"
      + "var setVal=function(el,val){if(!el)return;var d=Object.getOwnPropertyDescriptor(HTMLInputElement.prototype,'value');if(d&&d.set)d.set.call(el,val);else el.value=val;el.dispatchEvent(new Event('input',{bubbles:true}));el.dispatchEvent(new Event('change',{bubbles:true}));};"
      + "var pws=document.querySelectorAll('input[type=password]');"
      + "if(pws.length){setVal(pws[0]," + pJson + ");"
      + "  var form=pws[0].form||document;"
      + "  var users=form.querySelectorAll('input[type=email],input[type=text],input[name*=user],input[name*=login],input[name*=mail],input[name*=phone]');"
      + "  if(users.length&&" + uJson + ".length) setVal(users[0]," + uJson + ");"
      + "}"
      + "})();"
    activeView().runJavaScript(js)
    showPasswordHelper = false
    showToast("Данные подставлены")
  }

  function generateAndFillPasswordOnPage() {
    if (!activeView() || showingHome) return
    var pw = generateStrongPassword()
    var pJson = JSON.stringify(pw)
    var js = "(function(){"
      + "var setVal=function(el,val){if(!el)return;var d=Object.getOwnPropertyDescriptor(HTMLInputElement.prototype,'value');if(d&&d.set)d.set.call(el,val);else el.value=val;el.dispatchEvent(new Event('input',{bubbles:true}));el.dispatchEvent(new Event('change',{bubbles:true}));};"
      + "var pws=document.querySelectorAll('input[type=password]');"
      + "for(var i=0;i<pws.length;i++) setVal(pws[i]," + pJson + ");"
      + "var u='';var f=pws.length?(pws[0].form||document):document;"
      + "var ue=f.querySelector('input[type=email],input[type=text],input[name*=user],input[name*=login],input[name*=mail]');"
      + "if(ue) u=ue.value||'';return u;"
      + "})();"
    activeView().runJavaScript(js, function(foundUser) {
      copyToClipboard(pw)
      showPasswordHelper = false
      if (appSettings.savePasswords && !currentTab().isPrivate)
        pendingSaveCred = { host: hostFromUrl(currentTab().url), username: foundUser || "", password: pw }
      showToast("Надёжный пароль создан и скопирован")
    })
  }

  function openAddressEditor() {
    toolbarHidden = false
    searchPickerOpen = false
    addressEditMode = true
    editAddressField.text = showingHome ? "" : currentTab().url
    Qt.callLater(function() {
      editAddressField.forceActiveFocus()
      if (!showingHome) editAddressField.selectAll()
      Qt.inputMethod.show()
    })
  }

  function closeAddressEditor() {
    addressEditMode = false
    searchPickerOpen = false
    hideKeyboard()
  }

  function hideKeyboard() {
    Qt.inputMethod.hide()
    win.contentItem.forceActiveFocus()
  }

  function dismissPageKeyboard() {
    hideKeyboard()
    if (activeView() && !showingHome) {
      activeView().runJavaScript("if(document.activeElement && document.activeElement.blur) document.activeElement.blur();")
    }
  }

  function openQrScanner() {
    if (!lumenBridge.qrScannerSupported) {
      showToast("Сканер недоступен в этой сборке")
      return
    }
    qrScanResult = ""
    qrScanFormat = ""
    qrScannerPopup.open()
  }

  ListModel {
    id: tabsModel
    ListElement {
      tabUid: 1
      url: "about:blank"
      title: "Новая вкладка"
      isPrivate: false
      loaded: false
      muted: false
      audible: false
      previewPath: ""
      previewRev: 0
      lastUsed: 1
    }
  }

  function currentTab() {
    if (activeTabIndex >= 0 && activeTabIndex < tabsModel.count) return tabsModel.get(activeTabIndex)
    return { tabUid: 0, url: "about:blank", title: "Новая вкладка", isPrivate: false, loaded: false, muted: false, audible: false, previewPath: "", previewRev: 0, lastUsed: 0 }
  }

  function activeView() {
    if (activeTabIndex < 0 || activeTabIndex >= tabRepeater.count) return null
    var slot = tabRepeater.itemAt(activeTabIndex)
    return slot ? slot.view : null
  }

  function evictExcessBackgroundTabs() {
    var limit = appSettings.memorySaver ? 3 : 8
    while (loadedTabCount() > limit) {
      var victimIdx = -1
      var oldestSeq = 1e15
      for (var i = 0; i < tabsModel.count; ++i) {
        if (i === activeTabIndex) continue
        var t = tabsModel.get(i)
        if (t.loaded && !t.audible && t.lastUsed < oldestSeq) {
          oldestSeq = t.lastUsed
          victimIdx = i
        }
      }
      if (victimIdx < 0) break
      tabsModel.setProperty(victimIdx, "loaded", false)
    }
  }

  Timer {
    id: grabClearTimer
    interval: 450
    repeat: false
    onTriggered: win.grabbingTabUid = -1
  }

  function captureTabPreview(idx) {
    if (idx < 0 || idx >= tabsModel.count) return
    var t = tabsModel.get(idx)
    if (!t.loaded || !t.url || t.url === "about:blank") return
    if (idx === activeTabIndex && showingHome) return
    var slot = tabRepeater.itemAt(idx)
    var view = slot ? slot.view : null
    if (!view || view.width <= 0 || view.height <= 0) return

    var uid = t.tabUid
    var nextRev = t.previewRev + 1
    var path = lumenBridge.tabPreviewPath(uid, nextRev)
    var grabW = Math.min(360, Math.max(200, Math.round(win.width * 0.48)))
    var grabH = Math.min(540, Math.max(260, Math.round(win.height * 0.48)))

    grabbingTabUid = uid
    grabClearTimer.restart()

    try {
      view.grabToImage(function(result) {
        if (grabbingTabUid === uid) grabbingTabUid = -1
        if (!result) return
        if (!result.saveToFile(path)) return
        for (var i = 0; i < tabsModel.count; ++i) {
          if (tabsModel.get(i).tabUid === uid) {
            var oldRev = tabsModel.get(i).previewRev
            if (oldRev > 0) lumenBridge.removeTabPreview(uid, oldRev)
            tabsModel.setProperty(i, "previewPath", path)
            tabsModel.setProperty(i, "previewRev", nextRev)
            saveSession()
            break
          }
        }
      }, Qt.size(grabW, grabH))
    } catch (e) {
      if (grabbingTabUid === uid) grabbingTabUid = -1
    }
  }

  function openLink(targetUrl, isPrivate) {
    if (appSettings.openInNewTab && !showingHome)
      newTab(targetUrl, isPrivate === true ? true : currentTab().isPrivate, false)
    else
      navigate(targetUrl)
  }

  function newTab(target, isPrivate, inBackground) {
    if (!showingHome) captureTabPreview(activeTabIndex)
    var priv = isPrivate === true
    var cleanTarget = target && target !== "about:blank" ? target : "about:blank"
    var shouldLoad = (!inBackground && cleanTarget !== "about:blank")
    tabsModel.append({
      tabUid: nextTabUid++, url: cleanTarget,
      title: priv ? "Приватная вкладка" : "Новая вкладка",
      isPrivate: priv, loaded: shouldLoad, muted: false, audible: false,
      previewPath: "", previewRev: 0, lastUsed: tabUseSeq++
    })
    var idx = tabsModel.count - 1
    if (!inBackground) {
      activeTabIndex = idx
      showingHome = cleanTarget === "about:blank"
      toolbarHidden = false
      addressEditMode = false
      findBarVisible = false
      showPasswordHelper = false
      tabsSheet.close()
      evictExcessBackgroundTabs()
    }
    saveSession()
  }

  function switchTab(index) {
    if (index < 0 || index >= tabsModel.count) return
    if (index !== activeTabIndex && !showingHome) captureTabPreview(activeTabIndex)
    activeTabIndex = index
    tabsModel.setProperty(index, "lastUsed", tabUseSeq++)
    var tab = tabsModel.get(index)
    showingHome = !tab.url || tab.url === "about:blank"
    if (!showingHome && !tab.loaded) tabsModel.setProperty(index, "loaded", true)
    toolbarHidden = false
    addressEditMode = false
    findBarVisible = false
    showPasswordHelper = false
    tabsSheet.close()
    evictExcessBackgroundTabs()
    applyPagePreferences()
  }

  function closeTab(index) {
    if (index < 0 || index >= tabsModel.count) return
    var closing = tabsModel.get(index)
    var closingUid = closing.tabUid
    var pushedClosed = false
    if (closing.url && closing.url !== "about:blank") {
      var list = closedTabsHistory.slice(0)
      list.unshift({ url: closing.url, title: closing.title, isPrivate: closing.isPrivate })
      if (list.length > 6) list = list.slice(0, 6)
      closedTabsHistory = list
      pushedClosed = true
    }
    lumenBridge.cleanupTabPreviews(closingUid)

    if (tabsModel.count === 1) {
      tabsModel.clear()
      tabsModel.append({ tabUid: nextTabUid++, url: "about:blank", title: "Новая вкладка", isPrivate: false, loaded: false, muted: false, audible: false, previewPath: "", previewRev: 0, lastUsed: tabUseSeq++ })
      activeTabIndex = 0
      showingHome = true
      toolbarHidden = false
      findBarVisible = false
      showPasswordHelper = false
      saveSession()
      if (pushedClosed) showToast("Вкладка закрыта", true)
      return
    }
    tabsModel.remove(index)
    if (index < activeTabIndex) activeTabIndex--
    else if (index === activeTabIndex) activeTabIndex = Math.min(index, tabsModel.count - 1)
    var tab = currentTab()
    showingHome = !tab.url || tab.url === "about:blank"
    if (!showingHome && !tab.loaded) tabsModel.setProperty(activeTabIndex, "loaded", true)
    tabsModel.setProperty(activeTabIndex, "lastUsed", tabUseSeq++)
    toolbarHidden = false
    findBarVisible = false
    showPasswordHelper = false
    saveSession()
    if (pushedClosed) showToast("Вкладка закрыта", true)
  }

  function restoreClosedTab(idx) {
    var i = (typeof idx === "number") ? idx : 0
    if (i < 0 || i >= closedTabsHistory.length) return
    var list = closedTabsHistory.slice(0)
    var t = list.splice(i, 1)[0]
    closedTabsHistory = list
    newTab(t.url, t.isPrivate, false)
  }

  function closeOtherTabs() {
    var keep = currentTab()
    for (var i = 0; i < tabsModel.count; ++i) {
      if (i !== activeTabIndex) lumenBridge.cleanupTabPreviews(tabsModel.get(i).tabUid)
    }
    var snapshot = {
      tabUid: keep.tabUid, url: keep.url, title: keep.title, isPrivate: keep.isPrivate,
      loaded: keep.loaded, muted: keep.muted, audible: keep.audible,
      previewPath: keep.previewPath, previewRev: keep.previewRev, lastUsed: tabUseSeq++
    }
    tabsModel.clear()
    tabsModel.append(snapshot)
    activeTabIndex = 0
    switchTab(0)
    saveSession()
  }

  function closeAllPrivateTabs() {
    for (var i = tabsModel.count - 1; i >= 0; --i) {
      if (tabsModel.get(i).isPrivate) {
        lumenBridge.cleanupTabPreviews(tabsModel.get(i).tabUid)
        if (tabsModel.count === 1) {
          tabsModel.clear()
          tabsModel.append({ tabUid: nextTabUid++, url: "about:blank", title: "Новая вкладка", isPrivate: false, loaded: false, muted: false, audible: false, previewPath: "", previewRev: 0, lastUsed: tabUseSeq++ })
          activeTabIndex = 0
          showingHome = true
          toolbarHidden = false
          break
        }
        tabsModel.remove(i)
        if (i < activeTabIndex) activeTabIndex--
      }
    }
    activeTabIndex = Math.max(0, Math.min(activeTabIndex, tabsModel.count - 1))
    var tab = currentTab()
    showingHome = !tab.url || tab.url === "about:blank"
    if (!showingHome && !tab.loaded) tabsModel.setProperty(activeTabIndex, "loaded", true)
    toolbarHidden = false
    showToast("Приватные вкладки закрыты")
  }

  function unloadBackgroundTabs() {
    var count = 0
    for (var i = 0; i < tabsModel.count; ++i) {
      if (i === activeTabIndex && !showingHome) continue
      var t = tabsModel.get(i)
      if (t.loaded && !t.audible) {
        tabsModel.setProperty(i, "loaded", false)
        count++
      }
    }
    showToast(count > 0 ? ("ОЗУ освобождено (" + count + " вкл.)") : "Фон уже выгружен")
  }

  function toggleTabMute(index) {
    if (index < 0 || index >= tabsModel.count) return
    var m = !tabsModel.get(index).muted
    tabsModel.setProperty(index, "muted", m)
    if (index === activeTabIndex) showToast(m ? "Звук вкладки выключен" : "Звук вкладки включён")
  }

  function loadedTabCount() {
    var c = 0
    for (var i = 0; i < tabsModel.count; ++i) if (tabsModel.get(i).loaded) c++
    return c
  }

  Timer {
    interval: 25000
    running: true
    repeat: true
    onTriggered: saveSession()
  }

  function saveSession() {
    if (!appSettings.restoreSession) return
    var list = []
    for (var i = 0; i < tabsModel.count; ++i) {
      var t = tabsModel.get(i)
      if (t.isPrivate) continue
      list.push({
        url: t.url,
        title: t.title,
        previewPath: t.previewPath || "",
        previewRev: t.previewRev || 0
      })
    }
    appSettings.lastSession = JSON.stringify(list)
    syncSettingsNow()
  }

  function restoreSession() {
    var keepPaths = []
    if (appSettings.restoreSession) {
      try {
        var list = JSON.parse(appSettings.lastSession || "[]")
        if (list.length) {
          tabsModel.clear()
          for (var i = 0; i < list.length; ++i) {
            var u = list[i].url || "about:blank"
            var pp = (list[i].previewPath && lumenBridge.fileExists(list[i].previewPath)) ? list[i].previewPath : ""
            if (pp.length > 0) keepPaths.push(pp)
            tabsModel.append({
              tabUid: nextTabUid++, url: u, title: list[i].title || "Вкладка",
              isPrivate: false, loaded: (i === 0 && u !== "about:blank"),
              muted: false, audible: false,
              previewPath: pp, previewRev: list[i].previewRev || 0, lastUsed: tabUseSeq++
            })
          }
          activeTabIndex = 0
          var first = currentTab()
          showingHome = !first.url || first.url === "about:blank"
        }
      } catch (e) {}
    }
    lumenBridge.pruneUnusedPreviews(keepPaths)
  }

  function looksLikeUrl(str) {
    if (/^[a-zA-Z][a-zA-Z0-9+.-]*:/.test(str)) return true
    return str.indexOf(" ") < 0 && str.indexOf(".") >= 0
  }

  function navigate(input) {
    var value = (input || "").trim()
    if (!value.length) return
    var target
    if (/^[a-zA-Z][a-zA-Z0-9+.-]*:\/\//.test(value)) target = value
    else if (value.indexOf(" ") < 0 && value.indexOf(".") >= 0) target = "https://" + value
    else target = searchUrl(value)
    if (appSettings.forceHttps && target.indexOf("http://") === 0) target = "https://" + target.substring(7)

    showingHome = false
    addressEditMode = false
    toolbarHidden = false
    findBarVisible = false
    showPasswordHelper = false
    var existingView = activeView()
    tabsModel.setProperty(activeTabIndex, "url", target)
    tabsModel.setProperty(activeTabIndex, "loaded", true)
    tabsModel.setProperty(activeTabIndex, "lastUsed", tabUseSeq++)
    if (existingView) {
      existingView.url = target
      existingView.forceActiveFocus()
    } else {
      Qt.callLater(function() { if (activeView()) activeView().forceActiveFocus() })
    }
    evictExcessBackgroundTabs()
    saveSession()
  }

  function goHome() {
    showingHome = true
    addressEditMode = false
    toolbarHidden = false
    findBarVisible = false
    showPasswordHelper = false
    isFullscreen = false
    var uid = currentTab().tabUid
    lumenBridge.cleanupTabPreviews(uid)
    tabsModel.setProperty(activeTabIndex, "loaded", false)
    tabsModel.setProperty(activeTabIndex, "url", "about:blank")
    tabsModel.setProperty(activeTabIndex, "audible", false)
    tabsModel.setProperty(activeTabIndex, "previewPath", "")
    tabsModel.setProperty(activeTabIndex, "title", currentTab().isPrivate ? "Приватная вкладка" : "Новая вкладка")
    saveSession()
  }

  function searchUrl(query) {
    var q = encodeURIComponent(query)
    switch (appSettings.searchEngine) {
    case "Google":    return "https://www.google.com/search?q=" + q
    case "Bing":      return "https://www.bing.com/search?q=" + q
    case "Yandex":    return "https://yandex.ru/search/?text=" + q
    case "Startpage": return "https://www.startpage.com/sp/search?query=" + q
    case "Wikipedia": return "https://ru.wikipedia.org/w/index.php?search=" + q
    default:          return "https://duckduckgo.com/?q=" + q
    }
  }

  function translateCurrentPage() {
    var u = currentTab().url
    if (!u || u === "about:blank") return
    navigate("https://translate.google.com/translate?sl=auto&tl=ru&u=" + encodeURIComponent(u))
  }

  function scrollPageToTop() {
    if (!activeView() || showingHome) return
    toolbarHidden = false
    activeView().runJavaScript("window.scrollTo({top: 0, behavior: 'smooth'});")
  }

  function saveCurrentPageAsPdf() {
    if (!activeView() || showingHome) return
    var base = (currentTab().title || hostFromUrl(currentTab().url) || "page")
               .replace(/[\/\\?%*:|"<>]/g, "_").substring(0, 48)
    var info = lumenBridge.prepareDownload(base + ".pdf", "application/pdf", appSettings.sortFolders)
    if (!info.fullPath) return
    activeView().printToPdf(info.fullPath)
    downloads = [{
      id: nextDownloadId++, url: currentTab().url, filename: info.fileName,
      category: info.category, fullPath: info.fullPath,
      received: 0, total: 0, progress: 100, state: "active"
    }].concat(downloads)
    showToast("Сохраняю PDF…")
  }

  function buildSuggestions(query) {
    var q = (query || "").trim()
    if (!q.length) return []
    var lower = q.toLowerCase(), res = [], seen = {}
    if (looksLikeUrl(q)) {
      var direct = /^[a-zA-Z][a-zA-Z0-9+.-]*:/.test(q) ? q : ("https://" + q)
      res.push({ type: "url", title: q, url: direct })
      seen[direct] = true
    }
    res.push({ type: "search", title: "Найти «" + q + "» в " + appSettings.searchEngine, url: searchUrl(q) })
    var bms = appSettings.bookmarks || []
    for (var i = 0; i < bms.length && res.length < 7; ++i) {
      var b = bms[i]
      if (!seen[b.url] && ((b.title || "").toLowerCase().indexOf(lower) >= 0 || (b.url || "").toLowerCase().indexOf(lower) >= 0)) {
        seen[b.url] = true
        res.push({ type: "bookmark", title: b.title || b.url, url: b.url })
      }
    }
    var hist = appSettings.history || []
    for (var j = 0; j < hist.length && res.length < 10; ++j) {
      var h = hist[j]
      if (!seen[h.url] && ((h.title || "").toLowerCase().indexOf(lower) >= 0 || (h.url || "").toLowerCase().indexOf(lower) >= 0)) {
        seen[h.url] = true
        res.push({ type: "history", title: h.title || h.url, url: h.url })
      }
    }
    return res
  }

  function shortcutFavicon(item) {
    if (item.iconUrl && item.iconUrl.length > 0) return item.iconUrl
    var h = hostFromUrl(item.url)
    return h ? ("https://icons.duckduckgo.com/ip3/" + h + ".ico") : ""
  }

  function shortcutItems() {
    var defaults = [
      { name: "DuckDuckGo", url: "https://duckduckgo.com",  icon: "D", tint: "#fb923c", iconUrl: "https://icons.duckduckgo.com/ip3/duckduckgo.com.ico",  builtin: true },
      { name: "YouTube",    url: "https://m.youtube.com",   icon: "Y", tint: "#f87171", iconUrl: "https://icons.duckduckgo.com/ip3/youtube.com.ico",     builtin: true },
      { name: "Wikipedia",  url: "https://wikipedia.org",   icon: "W", tint: "#e2e8f0", iconUrl: "https://icons.duckduckgo.com/ip3/wikipedia.org.ico",   builtin: true },
      { name: "GitHub",     url: "https://github.com",      icon: "G", tint: "#93c5fd", iconUrl: "https://icons.duckduckgo.com/ip3/github.com.ico",      builtin: true },
      { name: "Reddit",     url: "https://reddit.com",      icon: "R", tint: "#fb7185", iconUrl: "https://icons.duckduckgo.com/ip3/reddit.com.ico",      builtin: true },
      { name: "Maps",       url: "https://maps.google.com", icon: "M", tint: "#34d399", iconUrl: "https://icons.duckduckgo.com/ip3/maps.google.com.ico", builtin: true }
    ]
    return defaults.concat(appSettings.customSites || [])
  }

  function saveCustomSite(name, url, pageIconUrl) {
    var cleanName = (name || "").trim(), cleanUrl = (url || "").trim()
    if (!cleanName.length || !cleanUrl.length) return false
    if (!/^[a-zA-Z][a-zA-Z0-9+.-]*:\/\//.test(cleanUrl)) cleanUrl = "https://" + cleanUrl
    var h = hostFromUrl(cleanUrl)
    var resolvedIcon = (pageIconUrl && pageIconUrl.length > 0) ? pageIconUrl : (h ? "https://icons.duckduckgo.com/ip3/" + h + ".ico" : "")
    var sites = (appSettings.customSites || []).slice(0)
    if (editingOriginalUrl.length > 0) {
      for (var i = 0; i < sites.length; ++i) {
        if (sites[i].url === editingOriginalUrl) {
          sites[i] = { name: cleanName, url: cleanUrl, icon: cleanName.charAt(0).toUpperCase(), tint: domainColor(cleanUrl), iconUrl: resolvedIcon, builtin: false }
          appSettings.customSites = sites
          editingOriginalUrl = ""
          syncSettingsNow()
          return true
        }
      }
    }
    for (var j = 0; j < sites.length; ++j) if (sites[j].url === cleanUrl) return false
    sites.push({ name: cleanName, url: cleanUrl, icon: cleanName.charAt(0).toUpperCase(), tint: domainColor(cleanUrl), iconUrl: resolvedIcon, builtin: false })
    appSettings.customSites = sites
    editingOriginalUrl = ""
    syncSettingsNow()
    return true
  }

  function removeCustomSiteByUrl(url) {
    var sites = (appSettings.customSites || []).slice(0)
    for (var i = sites.length - 1; i >= 0; --i) if (sites[i].url === url) sites.splice(i, 1)
    appSettings.customSites = sites
    syncSettingsNow()
  }

  function openAddSiteDialog(prefillName, prefillUrl, editOrig, iconUrl) {
    editingOriginalUrl = editOrig || ""
    pendingSiteIconUrl = iconUrl || ""
    siteNameField.text = prefillName || ""
    siteUrlField.text = prefillUrl || ""
    addSiteDialog.open()
  }

  function applyPagePreferences() {
    if (showingHome || !activeView()) return
    var view = activeView()
    view.zoomFactor = win.effectivePageZoom
    var reader = appSettings.readerMode, rTheme = appSettings.readerTheme, rSize = appSettings.readerFontSize
    var dark = win.forceDark, block = appSettings.blockTrackers, desk = win.desktopMode
    var pwMgr = appSettings.savePasswords && !currentTab().isPrivate

    var js = "(function(){try{"
      + "['lumen-reader-overlay','lumen-dark-style','lumen-tracker-block','lumen-desktop-vp','lumen-mobile-lock','lumen-color-scheme'].forEach(function(id){var el=document.getElementById(id);if(el)el.remove();});"
      + "document.documentElement.style.overflow='';"
      + "if(window.__lumenAdObs){window.__lumenAdObs.disconnect();window.__lumenAdObs=null;}"
      + "var vp=document.querySelector('meta[name=viewport]');"
      + "if(" + desk + "){"
      + "  if(!vp){vp=document.createElement('meta');vp.name='viewport';vp.id='lumen-desktop-vp';document.head.appendChild(vp);}"
      + "  if(vp.dataset.origContent===undefined) vp.dataset.origContent=vp.content||'';"
      + "  vp.content='width=1140';"
      + "}else{"
      + "  if(vp&&vp.dataset.origContent!==undefined){vp.content=vp.dataset.origContent;}"
      + "  if(!vp){vp=document.createElement('meta');vp.name='viewport';vp.content='width=device-width, initial-scale=1.0';document.head.appendChild(vp);}"
      + "  var ml=document.createElement('style');ml.id='lumen-mobile-lock';"
      + "  ml.textContent='html,body{max-width:100%!important;overflow-x:clip!important;touch-action:pan-y pinch-zoom!important;}';"
      + "  (document.head||document.documentElement).appendChild(ml);"
      + "}"
      + "if(" + block + "){"
      + "  var t=document.createElement('style');t.id='lumen-tracker-block';"
      + "  t.textContent='"
      + "iframe[src*=\"doubleclick.net\"],iframe[src*=\"googlesyndication.com\"],iframe[src*=\"googleadservices.com\"],"
      + "iframe[src*=\"adservice\"],iframe[src*=\"imasdk.googleapis.com\"],iframe[src*=\"an.yandex.ru\"],"
      + "iframe[src*=\"yastatic.net/pcode\"],iframe[src*=\"adfox.ru\"],iframe[src*=\"adriver.ru\"],iframe[src*=\"taboola\"],iframe[src*=\"outbrain\"],"
      + "ins.adsbygoogle,.adsbygoogle,[id^=\"google_ads_iframe\"],[id^=\"yandex_rtb\"],[class*=\"yandex_rtb\"],[id*=\"adfox\"],[class*=\"adfox\"],"
      + "[id^=\"smi2\"],.smi2,[class*=\"direct-ad\"],[class*=\"teaser\"],[class*=\"tizer\"],[id*=\"teaser\"],[id*=\"marketgid\"],[class*=\"mgbox\"],.mgheader,"
      + ".adv-block,.reklama,[id*=\"reklama\"],[data-ad-unit],[data-adv],[class*=\"push-popup\"],[class*=\"subscribe-push\"],"
      + "[class*=\"sticky-ad\"],[class*=\"ad-sticky\"],[class*=\"bottom-ad\"],[class*=\"ad-bottom\"],[id*=\"sticky_ad\"],[id*=\"bottom_ad\"],"
      + "[class*=\"floating-ad\"],[class*=\"catfish\"],[id*=\"catfish\"],[class*=\"adv-sticky\"],[class*=\"ad-footer\"],[class*=\"footer-ad\"],"
      + "[class*=\"ad-banner\"],[class*=\"sponsored-banner\"],"
      + ".ytp-ad-module,.ytp-ad-overlay-container,.ytp-ad-overlay-slot,.ytp-ad-player-overlay,.ytp-ad-player-overlay-layout,"
      + ".ytp-ad-image-overlay,.ytp-ad-text-overlay,.ytp-ad-action-interstitial,"
      + "ytd-ad-slot-renderer,ytd-in-feed-ad-layout-renderer,ytd-banner-promo-renderer,"
      + "ytm-promoted-sparkles-web-renderer,ytm-companion-ad-renderer,ytm-ad-slot-renderer,"
      + ".ima-ad-container,[id^=\"ima_ad\"],[class*=\"vast-ad\"],[id*=\"preroll-ad\"],[class*=\"preroll-overlay\"],"
      + "[class*=\"player-ad-overlay\"],[class*=\"video-ad-overlay\"]"
      + "{display:none!important;height:0!important;visibility:hidden!important;pointer-events:none!important;}';"
      + "  (document.head||document.documentElement).appendChild(t);"
      + "  if(window.Ya){"
      + "    if(window.Ya.adfoxCode) try{window.Ya.adfoxCode.create=function(){};window.Ya.adfoxCode.createAdaptive=function(){};}catch(e){}"
      + "    if(window.Ya.Context&&window.Ya.Context.AdvManager) try{window.Ya.Context.AdvManager.render=function(){};}catch(e){}"
      + "  }"
      + "  if(!window.__lumenBeaconPatched && navigator.sendBeacon){"
      + "    window.__lumenBeaconPatched=true;"
      + "    var origBeacon=navigator.sendBeacon.bind(navigator);"
      + "    navigator.sendBeacon=function(u,d){"
      + "      if(typeof u==='string' && /doubleclick\\.net|googlesyndication\\.com|google-analytics\\.com|googletagmanager\\.com|mc\\.yandex|an\\.yandex|adfox|adriver|target\\.my\\.com|fbevents|taboola\\.com|outbrain\\.com|adservice/i.test(u)) return true;"
      + "      return origBeacon(u,d);"
      + "    };"
      + "  }"
      + "  var isYt = location.hostname.indexOf('youtube.')>=0;"
      + "  var cleanLite=function(){"
      + "    if(isYt){"
      + "      var btns=document.querySelectorAll('.ytp-skip-ad-button,.ytp-ad-skip-button,.ytp-ad-skip-button-modern');"
      + "      for(var i=0;i<btns.length;i++){if(btns[i].offsetParent!==null){try{btns[i].click();}catch(e){}}}"
      + "      var ytP=document.querySelector('.html5-video-player');"
      + "      if(ytP){"
      + "        var ytV=ytP.querySelector('video');"
      + "        if(ytP.classList.contains('ad-showing')&&ytV){"
      + "          if(ytV.dataset.lumenWasMuted===undefined) ytV.dataset.lumenWasMuted=ytV.muted?'1':'0';"
      + "          ytV.muted=true;try{ytV.playbackRate=16;}catch(e){}"
      + "          if(isFinite(ytV.duration)&&ytV.duration>0.4){try{ytV.currentTime=ytV.duration-0.15;}catch(e){}}"
      + "        }else if(ytV&&ytV.dataset.lumenWasMuted!==undefined){"
      + "          ytV.muted=(ytV.dataset.lumenWasMuted==='1');delete ytV.dataset.lumenWasMuted;"
      + "          try{ytV.playbackRate=1;}catch(e){}"
      + "        }"
      + "      }"
      + "    }"
      + "    var traps=document.querySelectorAll('a[href*=\"doubleclick\"],a[href*=\"an.yandex\"],a[href*=\"adfox\"],a[href*=\"adriver\"],a[href*=\"adservice\"],a[href*=\"clickunder\"],a[href*=\"popads\"],a[href*=\"1xbet\"]');"
      + "    for(var j=0;j<traps.length;j++){if(!traps[j].querySelector('video')) traps[j].style.display='none';}"
      + "  };"
      + "  cleanLite();"
      + "  var scheduled=false;"
      + "  var obs=new MutationObserver(function(){"
      + "    if(scheduled) return; scheduled=true;"
      + "    setTimeout(function(){scheduled=false;cleanLite();},600);"
      + "  });"
      + "  if(document.body) obs.observe(document.body,{childList:true,subtree:true});"
      + "  window.__lumenAdObs=obs;"
      + "}"
      + "if(" + dark + "&&!" + reader + "){"
      + "  var cs=document.createElement('meta');cs.id='lumen-color-scheme';cs.name='color-scheme';cs.content='dark';(document.head||document.documentElement).appendChild(cs);"
      + "  var parseLuma=function(str){"
      + "    var m=(str||'').match(/rgba?\\((\\d+),\\s*(\\d+),\\s*(\\d+)(?:,\\s*([\\d.]+))?\\)/);"
      + "    if(!m) return null; if(m[4]!==undefined && parseFloat(m[4])===0) return null;"
      + "    return (parseInt(m[1])*299 + parseInt(m[2])*587 + parseInt(m[3])*114)/1000;"
      + "  };"
      + "  var bL=document.body?parseLuma(getComputedStyle(document.body).backgroundColor):null;"
      + "  var hL=parseLuma(getComputedStyle(document.documentElement).backgroundColor);"
      + "  var eff=(bL!==null)?bL:((hL!==null)?hL:255);"
      + "  var d=document.createElement('style');d.id='lumen-dark-style';"
      + "  if(eff>=115){"
      + "    d.textContent='html{filter:invert(0.91) hue-rotate(180deg) contrast(0.96)!important;background:#11141c!important;color-scheme:dark!important;}img,video,picture,canvas,svg,iframe,[style*=\"background-image\"]{filter:invert(1) hue-rotate(180deg)!important;}';"
      + "  }else{"
      + "    d.textContent='html,body{color-scheme:dark!important;}img,video{filter:brightness(0.92)!important;}';"
      + "  }"
      + "  (document.head||document.documentElement).appendChild(d);"
      + "}"
      + "if(" + reader + "){"
      + "  var bg='#f2e8d5',fg='#2c261e',sub='#6b5d4d',bd='#d6c9b2';"
      + "  if('" + rTheme + "'==='light'){bg='#f8f8fa';fg='#1c1e24';sub='#5f6570';bd='#e0e2e8';}"
      + "  if('" + rTheme + "'==='dark'){bg='#11141c';fg='#dce4f0';sub='#8a94a8';bd='#252c3b';}"
      + "  var src=document.querySelector('article')||document.querySelector('main')||document.querySelector('[role=main]')||document.body;"
      + "  var clone=src.cloneNode(true);"
      + "  clone.querySelectorAll('script,style,nav,aside,footer,header,form,iframe,.ad,.ads,.sidebar,.share,.comments').forEach(function(n){n.remove();});"
      + "  var ov=document.createElement('div');ov.id='lumen-reader-overlay';"
      + "  ov.style.cssText='position:fixed;inset:0;z-index:2147483647;overflow-y:auto;-webkit-overflow-scrolling:touch;background:'+bg+';color:'+fg+';padding:24px 20px 90px;font-family:Georgia,serif;line-height:1.75;font-size:" + rSize + "px;';"
      + "  var wrap=document.createElement('div');wrap.style.cssText='max-width:700px;margin:0 auto;';"
      + "  var h=document.createElement('h1');h.textContent=document.title;h.style.cssText='font-size:1.5em;line-height:1.28;margin:0 0 12px;font-weight:700;';"
      + "  var meta=document.createElement('div');meta.textContent=location.hostname;meta.style.cssText='font-size:0.75em;color:'+sub+';padding-bottom:14px;margin-bottom:18px;border-bottom:1px solid '+bd+';font-family:sans-serif;';"
      + "  wrap.appendChild(h);wrap.appendChild(meta);wrap.appendChild(clone);"
      + "  wrap.querySelectorAll('img,video,figure').forEach(function(m){m.style.maxWidth='100%';m.style.height='auto';m.style.borderRadius='14px';});"
      + "  wrap.querySelectorAll('a').forEach(function(a){a.style.color='#6366f1';});"
      + "  ov.appendChild(wrap);document.documentElement.appendChild(ov);"
      + "  document.documentElement.style.overflow='hidden';"
      + "}"
      + "if(" + pwMgr + " && !window.__lumenPwHooked){"
      + "  window.__lumenPwHooked=true;"
      + "  var lastUser='', lastPass='';"
      + "  document.addEventListener('focusin',function(ev){"
      + "    var el=ev.target; if(!el||el.tagName!=='INPUT') return;"
      + "    if(el.type==='password'){"
      + "      var ac=(el.autocomplete||'').toLowerCase();"
      + "      var pws=document.querySelectorAll('input[type=password]');"
      + "      var isNew=(ac==='new-password'||pws.length>1||/reg|sign[-_]?up|create/i.test(location.href+(el.name||'')));"
      + "      console.log('__LUMEN_PW_FOCUS__:'+JSON.stringify({isNew:isNew}));"
      + "    }"
      + "  },true);"
      + "  document.addEventListener('focusout',function(ev){"
      + "    var el=ev.target;"
      + "    if(el&&el.tagName==='INPUT'&&el.type==='password'){setTimeout(function(){console.log('__LUMEN_PW_BLUR__');},200);}"
      + "  },true);"
      + "  document.addEventListener('input',function(ev){"
      + "    var el=ev.target; if(!el||el.tagName!=='INPUT') return;"
      + "    if(el.type==='password') lastPass=el.value||'';"
      + "    else if(/^(text|email|tel)$/i.test(el.type)) lastUser=el.value||'';"
      + "  },true);"
      + "  var captureCred=function(form){"
      + "    var pwEl=form?form.querySelector('input[type=password]'):document.querySelector('input[type=password]');"
      + "    var pv=(pwEl&&pwEl.value)?pwEl.value:lastPass;"
      + "    if(!pv||pv.length<3) return;"
      + "    var uEl=form?form.querySelector('input[type=email],input[type=text],input[name*=user],input[name*=login],input[name*=mail]'):null;"
      + "    var uv=(uEl&&uEl.value)?uEl.value:lastUser;"
      + "    console.log('__LUMEN_CRED_SAVE__:'+JSON.stringify({host:location.hostname,username:uv,password:pv}));"
      + "    lastPass='';"
      + "  };"
      + "  document.addEventListener('submit',function(ev){captureCred(ev.target);},true);"
      + "  document.addEventListener('click',function(ev){"
      + "    var b=ev.target&&ev.target.closest?ev.target.closest('button,input[type=submit]'):null;"
      + "    if(b&&lastPass.length>=3) captureCred(b.form);"
      + "  },true);"
      + "}"
      + "}catch(err){}})();"
    view.runJavaScript(js)
  }

  function addHistoryEntry(title, url) {
    if (currentTab().isPrivate || !url || url === "about:blank") return
    title = title || url
    var items = (appSettings.history || []).slice(0)
    if (items.length && items[0].url === url) {
      items[0].title = title; items[0].time = Date.now()
      appSettings.history = items
      syncSettingsNow()
      return
    }
    items.unshift({ title: title, url: url, time: Date.now() })
    if (items.length > 300) items = items.slice(0, 300)
    appSettings.history = items
    syncSettingsNow()
  }

  function removeHistoryItem(url, time) {
    var items = (appSettings.history || []).slice(0)
    for (var i = items.length - 1; i >= 0; --i)
      if (items[i].url === url && (!time || items[i].time === time)) { items.splice(i, 1); break }
    appSettings.history = items
    syncSettingsNow()
  }

  function isBookmarked(url) {
    var items = appSettings.bookmarks || []
    for (var i = 0; i < items.length; ++i) if (items[i].url === url) return true
    return false
  }

  function isCurrentBookmarked() { return !showingHome && isBookmarked(currentTab().url) }

  function addBookmark(urlOverride, titleOverride) {
    var url = urlOverride || (activeView() ? activeView().url.toString() : "")
    var title = titleOverride || (activeView() ? activeView().title : "") || url
    if (!url || url === "about:blank") return
    var items = (appSettings.bookmarks || []).slice(0)
    for (var i = 0; i < items.length; ++i) if (items[i].url === url) return
    items.unshift({ title: title, url: url, added: Date.now() })
    appSettings.bookmarks = items
    syncSettingsNow()
    showToast("Сохранено в закладки")
  }

  function removeBookmark(url) {
    var items = (appSettings.bookmarks || []).slice(0)
    for (var i = items.length - 1; i >= 0; --i) if (items[i].url === url) items.splice(i, 1)
    appSettings.bookmarks = items
    syncSettingsNow()
  }

  function toggleCurrentBookmark() {
    if (showingHome) { librarySheet.activeSection = 0; librarySheet.open(); return }
    var u = currentTab().url
    if (isBookmarked(u)) { removeBookmark(u); showToast("Удалено из закладок") }
    else addBookmark(u, currentTab().title)
  }

  function stepPageZoom(delta) {
    appSettings.pageZoom = Math.max(0.5, Math.min(2.5, +(appSettings.pageZoom + delta).toFixed(1)))
    if (activeView()) activeView().zoomFactor = win.effectivePageZoom
    syncSettingsNow()
  }

  function resetPageZoom() {
    appSettings.pageZoom = 1.0
    if (activeView()) activeView().zoomFactor = win.effectivePageZoom
    syncSettingsNow()
    showToast("Масштаб 100%")
  }

  function openFindBar() {
    toolbarHidden = false
    findBarVisible = true
    findActiveMatch = 0
    findMatchCount = 0
    Qt.callLater(function() { findField.forceActiveFocus(); findField.selectAll(); Qt.inputMethod.show() })
  }

  function closeFindBar() {
    findBarVisible = false
    findField.text = ""
    if (activeView()) activeView().findText("")
    hideKeyboard()
  }

  function findInPage(text, forward) {
    if (!activeView() || showingHome) return
    findQuery = text
    try {
      if (!text) { activeView().findText(""); findActiveMatch = 0; findMatchCount = 0; return }
      if (forward === false) activeView().findText(text, WebEngineView.FindBackward)
      else activeView().findText(text)
    } catch (e) {}
  }

  function activeDownloadCount() {
    var c = 0
    for (var i = 0; i < downloads.length; ++i)
      if (downloads[i].state === "active" || downloads[i].state === "paused") c++
    return c
  }

  function formatBytes(b) {
    if (!b || b <= 0) return "0 Б"
    if (b < 1024) return b + " Б"
    if (b < 1048576) return (b / 1024).toFixed(1) + " КБ"
    return (b / 1048576).toFixed(1) + " МБ"
  }

  function folderLabel(cat) {
    switch (cat) {
    case "music":     return "Музыка"
    case "pictures":  return "Картинки"
    case "documents": return "Документы"
    default:          return "Загрузки"
    }
  }

  function folderColor(cat) {
    switch (cat) {
    case "music":     return win.musicColor
    case "pictures":  return win.pictureColor
    case "documents": return win.docColor
    default:          return appSettings.accentColor
    }
  }

  function folderIcon(cat) {
    switch (cat) {
    case "music":     return win.ico.music
    case "pictures":  return win.ico.image
    case "documents": return win.ico.file
    default:          return win.ico.download
    }
  }

  function handleDownloadRequested(download) {
    var id = nextDownloadId++
    var suggested = (download.downloadFileName || download.suggestedFileName
                     || (download.url ? download.url.toString().split("/").pop().split("?")[0] : "") || "file")
    var mime = download.mimeType || ""
    var info = lumenBridge.prepareDownload(suggested, mime, appSettings.sortFolders)
    try {
      if (info.dir) download.downloadDirectory = info.dir
      if (info.fileName) download.downloadFileName = info.fileName
    } catch (e) {}

    var finalName = info.fileName || suggested
    var category = info.category || "downloads"
    var fullPath = info.fullPath || ""

    downloadRequests[id] = download
    downloads = [{
      id: id, url: download.url ? download.url.toString() : "",
      filename: finalName, category: category, fullPath: fullPath,
      received: 0, total: download.totalBytes || 0, progress: 0, state: "active"
    }].concat(downloads)

    try { download.accept() } catch (e) {}
    try {
      download.receivedBytesChanged.connect(function() {
        var tot = download.totalBytes || 0, rec = download.receivedBytes || 0
        updateDownload(id, { received: rec, total: tot, progress: tot > 0 ? Math.round(rec / tot * 100) : 0 })
      })
      download.isPausedChanged.connect(function() {
        updateDownload(id, { state: download.isPaused ? "paused" : "active" })
      })
      download.stateChanged.connect(function() {
        var st = "active"
        if (download.state === WebEngineDownloadRequest.DownloadCompleted) st = "done"
        else if (download.state === WebEngineDownloadRequest.DownloadCancelled
                 || download.state === WebEngineDownloadRequest.DownloadInterrupted) st = "failed"
        updateDownload(id, {
          state: st,
          progress: st === "done" ? 100 : (download.totalBytes > 0 ? Math.round(download.receivedBytes / download.totalBytes * 100) : 0),
          total: download.totalBytes || 0
        })
        if (st === "done") { showToast("В " + folderLabel(category) + ": " + finalName); delete downloadRequests[id] }
        else if (st === "failed") delete downloadRequests[id]
      })
    } catch (e) {}

    showToast("В " + folderLabel(category) + ": " + finalName)
  }

  function updateDownload(id, patch) {
    var list = downloads.slice(0)
    for (var i = 0; i < list.length; ++i) {
      if (list[i].id === id) {
        var copy = {}; for (var k in list[i]) copy[k] = list[i][k]
        for (var p in patch) copy[p] = patch[p]
        list[i] = copy; break
      }
    }
    downloads = list
  }

  function updateDownloadByPath(fullPath, patch) {
    var list = downloads.slice(0)
    for (var i = 0; i < list.length; ++i) {
      if (list[i].fullPath === fullPath) {
        var copy = {}; for (var k in list[i]) copy[k] = list[i][k]
        for (var p in patch) copy[p] = patch[p]
        list[i] = copy; break
      }
    }
    downloads = list
  }

  function toggleDownloadPause(id) {
    var req = downloadRequests[id]; if (!req) return
    try { if (req.isPaused) req.resume(); else req.pause() } catch (e) {}
  }

  function cancelDownload(id) {
    var req = downloadRequests[id]
    if (req) { try { req.cancel() } catch (e) {} delete downloadRequests[id] }
    updateDownload(id, { state: "failed" })
  }

  function clearFinishedDownloads() {
    var list = []
    for (var i = 0; i < downloads.length; ++i)
      if (downloads[i].state === "active" || downloads[i].state === "paused") list.push(downloads[i])
    downloads = list
  }

  function showToast(msg, withUndo) { toast.show(msg, withUndo === true) }

  component VectorIcon: Image {
    property string paths: ""
    property color iconColor: win.textPrimary
    property real size: dp(20)
    property bool filled: false
    property real stroke: 1.9
    readonly property string hexColor: {
      var s = iconColor.toString()
      if (s.length === 9 && s.charAt(0) === "#") s = "#" + s.substring(3)
      return s.replace("#", "%23")
    }
    width: size
    height: size
    sourceSize.width: Math.max(32, Math.round(size * 1.5))
    sourceSize.height: Math.max(32, Math.round(size * 1.5))
    fillMode: Image.PreserveAspectFit
    smooth: true
    antialiasing: true
    source: "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='"
            + (filled ? hexColor : "none") + "' stroke='" + hexColor
            + "' stroke-width='" + stroke + "' stroke-linecap='round' stroke-linejoin='round'>" + paths + "</svg>"
  }

  // Подгружаемый фавикон сайта/поисковика с резервной буквой только при оффлайне
  component SiteFavicon: Item {
    id: favRoot
    property string pageUrl: ""
    property string iconUrl: ""
    property string fallbackText: ""
    property color tintColor: appSettings.accentColor
    property real iconSize: dp(20)
    property real boxSize: dp(34)
    property real boxRadius: boxSize / 2
    property bool showBox: true

    implicitWidth: boxSize
    implicitHeight: boxSize

    readonly property string host: win.hostFromUrl(pageUrl)
    readonly property string primarySrc: iconUrl.length > 0 ? iconUrl : (host.length > 0 ? ("https://icons.duckduckgo.com/ip3/" + host + ".ico") : "")

    Rectangle {
      anchors.fill: parent
      radius: favRoot.boxRadius
      visible: favRoot.showBox
      color: (favImage.status === Image.Ready)
             ? "#1b2234"
             : Qt.rgba(favRoot.tintColor.r, favRoot.tintColor.g, favRoot.tintColor.b, 0.16)
      border.color: (favImage.status === Image.Ready) ? win.bgBorder : "transparent"
      border.width: 1
    }

    Image {
      id: favImage
      anchors.centerIn: parent
      width: favRoot.iconSize
      height: favRoot.iconSize
      sourceSize.width: dp(40)
      sourceSize.height: dp(40)
      fillMode: Image.PreserveAspectFit
      asynchronous: true
      cache: true
      smooth: true
      property int fallbackStep: 0
      source: favRoot.primarySrc
      visible: status === Image.Ready
      onStatusChanged: {
        if (status === Image.Error) {
          if (fallbackStep === 0 && favRoot.host.length > 0) {
            fallbackStep = 1
            source = "https://" + favRoot.host + "/favicon.ico"
          } else if (fallbackStep === 1 && favRoot.host.length > 0) {
            fallbackStep = 2
            source = "https://www.google.com/s2/favicons?domain=" + favRoot.host + "&sz=64"
          }
        }
      }
      Connections {
        target: favRoot
        function onPrimarySrcChanged() {
          favImage.fallbackStep = 0
          favImage.source = favRoot.primarySrc
        }
      }
    }

    Text {
      visible: favImage.status !== Image.Ready
      anchors.centerIn: parent
      text: favRoot.fallbackText.length > 0
            ? favRoot.fallbackText.charAt(0).toUpperCase()
            : (favRoot.host.length > 0 ? favRoot.host.charAt(0).toUpperCase() : "?")
      color: favRoot.tintColor
      font.pixelSize: Math.max(dp(11), Math.round(favRoot.boxSize * 0.42))
      font.weight: Font.Bold
    }
  }

  component RoundIconButton: ToolButton {
    property string iconPath: ""
    property color iconColor: win.textPrimary
    property bool iconFilled: false
    property real size: dp(42)
    property real iconSize: dp(19)
    implicitWidth: size
    implicitHeight: size
    padding: 0
    scale: down ? 0.90 : 1.0
    Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutCubic } }
    background: Rectangle {
      radius: width / 2
      color: parent.down ? win.bgCardHover : "transparent"
    }
    contentItem: Item {
      VectorIcon {
        anchors.centerIn: parent
        paths: parent.parent.iconPath
        filled: parent.parent.iconFilled
        size: parent.parent.iconSize
        iconColor: parent.parent.enabled ? parent.parent.iconColor : win.textMuted
      }
    }
  }

  component TabBadgeButton: ToolButton {
    property int count: 1
    property bool isPrivate: false
    property real size: dp(42)
    implicitWidth: size
    implicitHeight: size
    padding: 0
    scale: down ? 0.90 : 1.0
    Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutCubic } }
    background: Rectangle {
      radius: width / 2
      color: parent.down ? win.bgCardHover : "transparent"
    }
    contentItem: Item {
      Rectangle {
        anchors.centerIn: parent
        width: dp(21)
        height: dp(21)
        radius: dp(6.5)
        color: parent.parent.isPrivate ? Qt.rgba(0.75, 0.52, 0.99, 0.14) : "transparent"
        border.color: parent.parent.isPrivate ? win.privateAccent : win.textPrimary
        border.width: 1.85
        Text {
          anchors.centerIn: parent
          text: parent.parent.parent.count > 99 ? "∞" : parent.parent.parent.count
          color: parent.parent.parent.isPrivate ? win.privateAccent : win.textPrimary
          font.pixelSize: win.fontXS
          font.weight: Font.Bold
        }
      }
    }
  }

  component PillBtn: Button {
    property color bg: win.bgCard
    property color fg: win.textPrimary
    property color bd: "transparent"
    property bool bold: false
    property int align: Text.AlignHCenter
    flat: true
    implicitHeight: dp(42)
    scale: down ? 0.96 : 1.0
    Behavior on scale { NumberAnimation { duration: 80 } }
    background: Rectangle {
      radius: height / 2
      color: parent.down ? win.bgCardHover : parent.bg
      border.color: parent.bd
    }
    contentItem: Text {
      text: parent.text
      color: parent.fg
      font.pixelSize: win.fontS
      font.weight: parent.bold ? Font.DemiBold : Font.Normal
      horizontalAlignment: parent.align
      verticalAlignment: Text.AlignVCenter
      leftPadding: parent.align === Text.AlignLeft ? dp(14) : 0
      elide: Text.ElideRight
    }
  }

  component LumenSwitchRow: RowLayout {
    property string label: ""
    property string hint: ""
    property bool checked: false
    signal toggled(bool value)
    Layout.fillWidth: true
    Layout.topMargin: dp(4)
    spacing: dp(12)
    ColumnLayout {
      Layout.fillWidth: true
      spacing: dp(2)
      Text {
        text: label
        color: win.textPrimary
        font.pixelSize: win.fontM
        wrapMode: Text.WordWrap
        Layout.fillWidth: true
      }
      Text {
        visible: hint.length > 0
        text: hint
        color: win.textMuted
        font.pixelSize: win.fontXS
        wrapMode: Text.WordWrap
        Layout.fillWidth: true
      }
    }
    Rectangle {
      width: dp(46)
      height: dp(26)
      radius: dp(13)
      color: checked ? appSettings.accentColor : "#252c3d"
      Behavior on color { ColorAnimation { duration: 130 } }
      Rectangle {
        width: dp(20)
        height: dp(20)
        radius: dp(10)
        y: dp(3)
        x: checked ? parent.width - width - dp(3) : dp(3)
        color: checked ? "#090b10" : "#b8c2d8"
        Behavior on x { NumberAnimation { duration: 130; easing.type: Easing.OutCubic } }
      }
      MouseArea {
        anchors.fill: parent
        onClicked: toggled(!checked)
      }
    }
  }

  Item {
    anchors.fill: parent

    Rectangle {
      anchors.fill: parent
      color: win.bgBase
    }

    Rectangle {
      id: homeRoot
      anchors.fill: parent
      visible: win.showingHome && !win.addressEditMode
      color: win.currentTab().isPrivate ? "#0f0b17" : win.bgBase

      Rectangle {
        width: dp(240)
        height: dp(240)
        radius: width / 2
        x: -dp(70)
        y: -dp(50)
        color: win.currentTab().isPrivate ? win.privateAccent : appSettings.accentColor
        opacity: 0.055
      }
      Rectangle {
        width: dp(180)
        height: dp(180)
        radius: width / 2
        x: parent.width - dp(100)
        y: dp(80)
        color: win.currentTab().isPrivate ? "#8b5cf6" : "#38bdf8"
        opacity: 0.035
      }

      Flickable {
        anchors.fill: parent
        anchors.bottomMargin: win.barHeight + dp(12)
        contentWidth: width
        contentHeight: Math.max(height, homeContent.implicitHeight + dp(24))
        flickableDirection: Flickable.VerticalFlick
        interactive: true
        boundsBehavior: Flickable.StopAtBounds
        clip: true
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        ColumnLayout {
          id: homeContent
          width: parent.width
          spacing: 0

          // Верхняя шапка
          RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: dp(18)
            Layout.rightMargin: dp(16)
            Layout.topMargin: dp(16)
            spacing: dp(8)

            RowLayout {
              spacing: dp(10)
              Rectangle {
                width: dp(38)
                height: dp(38)
                radius: dp(12)
                gradient: Gradient {
                  orientation: Gradient.Horizontal
                  GradientStop { position: 0.0; color: win.currentTab().isPrivate ? win.privateAccent : appSettings.accentColor }
                  GradientStop { position: 1.0; color: win.currentTab().isPrivate ? "#8b5cf6" : "#5eead4" }
                }
                VectorIcon {
                  anchors.centerIn: parent
                  paths: "<path d='M8.5 6v12h8' stroke-width='2.9'/><circle cx='17' cy='6.5' r='1.7' fill='%23090b10' stroke='none'/>"
                  iconColor: "#090b10"
                  size: dp(19)
                }
              }
              Text {
                text: "Lumen"
                color: win.currentTab().isPrivate ? "#e9d5ff" : win.textPrimary
                font.pixelSize: dp(21)
                font.weight: Font.Bold
                font.letterSpacing: 0.2
              }
              Rectangle {
                visible: win.currentTab().isPrivate
                height: dp(24)
                width: privTagTxt.implicitWidth + dp(14)
                radius: dp(12)
                color: "#2b1d42"
                border.color: win.privateAccent
                Text {
                  id: privTagTxt
                  anchors.centerIn: parent
                  text: "Инкогнито"
                  color: "#e9d5ff"
                  font.pixelSize: win.fontXS
                  font.weight: Font.DemiBold
                }
              }
            }

            Item { Layout.fillWidth: true }

            Rectangle {
              visible: win.downloads.length > 0
              width: dp(40)
              height: dp(40)
              radius: dp(20)
              color: dlHomeMouse.pressed ? win.bgCardHover : win.bgCard
              border.color: win.activeDownloadCount() > 0 ? appSettings.accentColor : win.bgBorder
              scale: dlHomeMouse.pressed ? 0.91 : 1.0
              Behavior on scale { NumberAnimation { duration: 90 } }
              VectorIcon {
                anchors.centerIn: parent
                paths: win.ico.download
                iconColor: appSettings.accentColor
                size: dp(18)
              }
              Rectangle {
                anchors.top: parent.top
                anchors.right: parent.right
                anchors.margins: -dp(2)
                width: dp(16)
                height: dp(16)
                radius: dp(8)
                color: appSettings.accentColor
                Text {
                  anchors.centerIn: parent
                  text: win.downloads.length
                  color: "#090b10"
                  font.pixelSize: dp(9)
                  font.weight: Font.Bold
                }
              }
              MouseArea {
                id: dlHomeMouse
                anchors.fill: parent
                onClicked: downloadsSheet.open()
              }
            }

            Rectangle {
              width: dp(40)
              height: dp(40)
              radius: dp(20)
              color: libHomeMouse.pressed ? win.bgCardHover : win.bgCard
              border.color: win.bgBorder
              scale: libHomeMouse.pressed ? 0.91 : 1.0
              Behavior on scale { NumberAnimation { duration: 90 } }
              VectorIcon {
                anchors.centerIn: parent
                paths: win.ico.star
                iconColor: win.textSecondary
                size: dp(18)
              }
              MouseArea {
                id: libHomeMouse
                anchors.fill: parent
                onClicked: { librarySheet.activeSection = 0; librarySheet.open() }
              }
            }

            Rectangle {
              width: dp(40)
              height: dp(40)
              radius: dp(20)
              color: win.currentTab().isPrivate ? "#2c1e42" : (privBtnMouse.pressed ? win.bgCardHover : win.bgCard)
              border.color: win.currentTab().isPrivate ? win.privateAccent : win.bgBorder
              scale: privBtnMouse.pressed ? 0.91 : 1.0
              Behavior on scale { NumberAnimation { duration: 90 } }
              VectorIcon {
                anchors.centerIn: parent
                paths: win.ico.incognito
                iconColor: win.currentTab().isPrivate ? win.privateAccent : win.textSecondary
                size: dp(19)
              }
              MouseArea {
                id: privBtnMouse
                anchors.fill: parent
                onClicked: {
                  if (win.currentTab().isPrivate) win.newTab("about:blank", false, false)
                  else win.newTab("about:blank", true, false)
                }
              }
            }
          }

          // Приветствие под шапкой
          ColumnLayout {
            visible: appSettings.showGreeting
            Layout.fillWidth: true
            Layout.leftMargin: dp(20)
            Layout.rightMargin: dp(20)
            Layout.topMargin: dp(22)
            spacing: dp(4)

            Text {
              text: {
                if (win.currentTab().isPrivate) return "Приватный просмотр"
                var h = new Date().getHours()
                if (h < 5) return "Доброй ночи"
                if (h < 12) return "Доброе утро"
                if (h < 18) return "Добрый день"
                return "Добрый вечер"
              }
              color: win.currentTab().isPrivate ? "#e9d5ff" : win.textPrimary
              font.pixelSize: win.fontGreeting
              font.weight: Font.Bold
              Layout.fillWidth: true
            }
            Text {
              text: {
                if (win.currentTab().isPrivate) return "История и cookies не сохраняются после закрытия"
                var d = new Date()
                var days = ["Воскресенье", "Понедельник", "Вторник", "Среда", "Четверг", "Пятница", "Суббота"]
                var months = ["января", "февраля", "марта", "апреля", "мая", "июня", "июля", "августа", "сентября", "октября", "ноября", "декабря"]
                return days[d.getDay()] + ", " + d.getDate() + " " + months[d.getMonth()]
              }
              color: win.textMuted
              font.pixelSize: win.fontS
              wrapMode: Text.WordWrap
              Layout.fillWidth: true
            }
          }

          // Заголовок быстрого доступа
          RowLayout {
            visible: appSettings.showHomeShortcuts
            Layout.fillWidth: true
            Layout.leftMargin: dp(18)
            Layout.rightMargin: dp(18)
            Layout.topMargin: dp(24)
            Text {
              text: "БЫСТРЫЙ ДОСТУП"
              color: win.textMuted
              font.pixelSize: win.fontXS
              font.weight: Font.DemiBold
              font.letterSpacing: 1.1
              Layout.fillWidth: true
            }
            Text {
              visible: (appSettings.customSites || []).length > 0
              text: "Удерживайте для опций"
              color: win.textMuted
              font.pixelSize: win.fontXS
            }
          }

          // Только круглый быстрый доступ с подгружаемыми иконками
          GridLayout {
            id: quickGrid
            visible: appSettings.showHomeShortcuts
            Layout.fillWidth: true
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(12)
            columns: homeRoot.width >= dp(520) ? 5 : 4
            rowSpacing: dp(14)
            columnSpacing: dp(8)

            readonly property real tileSize: appSettings.denseTiles ? dp(52) : dp(58)

            Repeater {
              model: win.shortcutItems()
              delegate: Item {
                Layout.fillWidth: true
                Layout.preferredHeight: quickGrid.tileSize + dp(26)

                ColumnLayout {
                  anchors.centerIn: parent
                  width: parent.width
                  spacing: dp(7)

                  Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    width: quickGrid.tileSize
                    height: quickGrid.tileSize
                    radius: quickGrid.tileSize / 2
                    color: tileMouse.pressed ? win.bgCardHover : win.bgCard
                    border.color: tileMouse.pressed ? modelData.tint : win.bgBorder
                    border.width: 1
                    scale: tileMouse.pressed ? 0.92 : 1.0
                    Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutCubic } }

                    SiteFavicon {
                      anchors.centerIn: parent
                      boxSize: quickGrid.tileSize - dp(4)
                      boxRadius: boxSize / 2
                      iconSize: appSettings.denseTiles ? dp(26) : dp(28)
                      pageUrl: modelData.url
                      iconUrl: modelData.iconUrl || ""
                      fallbackText: modelData.icon || modelData.name
                      tintColor: modelData.tint
                      showBox: false
                    }
                  }

                  Text {
                    Layout.fillWidth: true
                    text: modelData.name
                    color: win.textSecondary
                    font.pixelSize: win.fontXS
                    elide: Text.ElideRight
                    maximumLineCount: 1
                    horizontalAlignment: Text.AlignHCenter
                  }
                }
                MouseArea {
                  id: tileMouse
                  anchors.fill: parent
                  onClicked: win.navigate(modelData.url)
                  onPressAndHold: { win.shortcutMenuTarget = modelData; shortcutActionSheet.open() }
                }
              }
            }

            // Кнопка «Добавить» (строго круглая, того же размера)
            Item {
              Layout.fillWidth: true
              Layout.preferredHeight: quickGrid.tileSize + dp(26)
              ColumnLayout {
                anchors.centerIn: parent
                width: parent.width
                spacing: dp(7)
                Rectangle {
                  Layout.alignment: Qt.AlignHCenter
                  width: quickGrid.tileSize
                  height: quickGrid.tileSize
                  radius: quickGrid.tileSize / 2
                  color: addMouse.pressed ? win.bgCard : "#121622"
                  border.color: win.bgBorder
                  border.width: 1.2
                  scale: addMouse.pressed ? 0.92 : 1.0
                  Behavior on scale { NumberAnimation { duration: 90 } }
                  VectorIcon {
                    anchors.centerIn: parent
                    paths: win.ico.plus
                    iconColor: win.textSecondary
                    size: dp(20)
                  }
                }
                Text {
                  Layout.fillWidth: true
                  text: "Добавить"
                  color: win.textMuted
                  font.pixelSize: win.fontXS
                  horizontalAlignment: Text.AlignHCenter
                }
              }
              MouseArea {
                id: addMouse
                anchors.fill: parent
                onClicked: win.openAddSiteDialog("", "", "", "")
              }
            }
          }

          Text {
            visible: appSettings.showHomeBookmarks && (appSettings.bookmarks || []).length > 0
            text: "ЗАКЛАДКИ"
            color: win.textMuted
            font.pixelSize: win.fontXS
            font.weight: Font.DemiBold
            font.letterSpacing: 1.1
            Layout.leftMargin: dp(18)
            Layout.topMargin: dp(22)
          }
          ListView {
            visible: appSettings.showHomeBookmarks && (appSettings.bookmarks || []).length > 0
            Layout.fillWidth: true
            Layout.preferredHeight: dp(42)
            Layout.leftMargin: dp(16)
            Layout.rightMargin: dp(16)
            Layout.topMargin: dp(8)
            orientation: ListView.Horizontal
            spacing: dp(8)
            clip: true
            model: (appSettings.bookmarks || []).slice(0, 10)
            delegate: Rectangle {
              height: dp(38)
              width: Math.min(bmText.implicitWidth + dp(46), dp(190))
              radius: dp(19)
              color: bmChipMouse.pressed ? win.bgCardHover : win.bgCard
              border.color: win.bgBorder
              scale: bmChipMouse.pressed ? 0.96 : 1.0
              Behavior on scale { NumberAnimation { duration: 80 } }
              RowLayout {
                anchors.fill: parent
                anchors.leftMargin: dp(10)
                anchors.rightMargin: dp(12)
                spacing: dp(7)
                SiteFavicon {
                  boxSize: dp(20)
                  boxRadius: dp(10)
                  iconSize: dp(14)
                  pageUrl: modelData.url
                  fallbackText: modelData.title || modelData.url
                  tintColor: win.domainColor(modelData.url)
                  showBox: false
                }
                Text {
                  id: bmText
                  text: modelData.title || modelData.url
                  color: win.textPrimary
                  font.pixelSize: win.fontS
                  elide: Text.ElideRight
                  Layout.fillWidth: true
                }
              }
              MouseArea {
                id: bmChipMouse
                anchors.fill: parent
                onClicked: win.navigate(modelData.url)
              }
            }
          }

          Text {
            visible: appSettings.showHomeHistory && (appSettings.history || []).length > 0 && !win.currentTab().isPrivate
            text: "НЕДАВНО"
            color: win.textMuted
            font.pixelSize: win.fontXS
            font.weight: Font.DemiBold
            font.letterSpacing: 1.1
            Layout.leftMargin: dp(18)
            Layout.topMargin: dp(22)
          }
          ListView {
            visible: appSettings.showHomeHistory && (appSettings.history || []).length > 0 && !win.currentTab().isPrivate
            Layout.fillWidth: true
            Layout.preferredHeight: contentHeight
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(8)
            interactive: false
            model: (appSettings.history || []).slice(0, 5)
            spacing: dp(8)
            delegate: Rectangle {
              width: ListView.view.width
              height: dp(58)
              radius: dp(18)
              color: histMouse.pressed ? win.bgCardHover : win.bgCard
              border.color: win.bgBorder
              scale: histMouse.pressed ? 0.98 : 1.0
              Behavior on scale { NumberAnimation { duration: 80 } }
              RowLayout {
                anchors.fill: parent
                anchors.leftMargin: dp(12)
                anchors.rightMargin: dp(12)
                spacing: dp(12)
                SiteFavicon {
                  boxSize: dp(36)
                  boxRadius: dp(18)
                  iconSize: dp(20)
                  pageUrl: modelData.url
                  fallbackText: win.hostFromUrl(modelData.url)
                  tintColor: win.domainColor(modelData.url)
                }
                ColumnLayout {
                  Layout.fillWidth: true
                  spacing: dp(2)
                  Text {
                    text: modelData.title || modelData.url
                    color: win.textPrimary
                    font.pixelSize: win.fontM
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                  }
                  Text {
                    text: win.hostFromUrl(modelData.url)
                    color: win.textMuted
                    font.pixelSize: win.fontXS
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                  }
                }
                VectorIcon {
                  paths: win.ico.arrowRight
                  iconColor: win.textMuted
                  size: dp(15)
                }
              }
              MouseArea {
                id: histMouse
                anchors.fill: parent
                onClicked: win.navigate(modelData.url)
              }
            }
          }

          Item { Layout.preferredHeight: dp(20) }
        }
      }
    }

    Item {
      id: browserStack
      anchors.fill: parent
      anchors.topMargin: win.findBarVisible ? win.barHeight : 0
      anchors.bottomMargin: (appSettings.alwaysShowToolbar && !win.showingHome && !win.isFullscreen && !win.findBarVisible) ? win.barHeight : 0
      visible: !win.showingHome && !win.addressEditMode

      Repeater {
        id: tabRepeater
        model: tabsModel
        delegate: Item {
          id: tabSlot
          anchors.fill: parent
          readonly property bool isCurrentTab: index === win.activeTabIndex && !win.showingHome
          readonly property var view: viewLoader.item
          visible: isCurrentTab || (model.tabUid === win.grabbingTabUid)
          z: isCurrentTab ? 2 : 1

          Loader {
            id: viewLoader
            anchors.fill: parent
            active: model.loaded && model.url !== "about:blank"
            asynchronous: false

            sourceComponent: Component {
              WebEngineView {
                id: webView
                property real lastScrollY: 0
                anchors.fill: parent
                profile: model.isPrivate ? privateProfile : mainProfile
                zoomFactor: win.effectivePageZoom
                audioMuted: model.muted
                lifecycleState: tabSlot.isCurrentTab
                                ? WebEngineView.LifecycleState.Active
                                : ((appSettings.memorySaver && !recentlyAudible)
                                   ? WebEngineView.LifecycleState.Frozen
                                   : WebEngineView.LifecycleState.Active)
                settings.showScrollBars: !appSettings.hideScrollBars
                settings.javascriptEnabled: appSettings.jsEnabled
                settings.fullScreenSupportEnabled: true
                settings.localStorageEnabled: !model.isPrivate
                settings.pluginsEnabled: true
                settings.pdfViewerEnabled: true

                Timer {
                  id: previewGrabTimer
                  interval: 450
                  repeat: false
                  onTriggered: win.captureTabPreview(index)
                }

                Timer {
                  id: scrollPreviewTimer
                  interval: 600
                  repeat: false
                  onTriggered: win.captureTabPreview(index)
                }

                Component.onCompleted: {
                  if (model.url && model.url !== "about:blank") url = model.url
                }

                onScrollPositionChanged: {
                  if (!tabSlot.isCurrentTab || win.addressEditMode || win.findBarVisible || win.isFullscreen) return
                  var y = scrollPosition.y, dy = y - lastScrollY
                  lastScrollY = y
                  if (y <= 12) win.toolbarHidden = false
                  else if (dy > 16 && y > 64) win.toolbarHidden = true
                  else if (dy < -12) win.toolbarHidden = false
                  scrollPreviewTimer.restart()
                }

                onRecentlyAudibleChanged: tabsModel.setProperty(index, "audible", recentlyAudible)
                onUrlChanged: {
                  var cu = url.toString()
                  if (cu && cu !== "about:blank") tabsModel.setProperty(index, "url", cu)
                }
                onTitleChanged: tabsModel.setProperty(index, "title", title || (model.isPrivate ? "Приватная вкладка" : "Новая вкладка"))

                onLoadingChanged: function(loadRequest) {
                  if (loadRequest.status === WebEngineView.LoadSucceededStatus) {
                    win.toolbarHidden = false
                    lastScrollY = 0
                    win.addHistoryEntry(title, url.toString())
                    if (index === win.activeTabIndex) {
                      win.applyPagePreferences()
                      previewGrabTimer.restart()
                    }
                  }
                }

                onJavaScriptConsoleMessage: function(level, message, lineNumber, sourceID) {
                  if (message.indexOf("__LUMEN_PW_FOCUS__:") === 0) {
                    try {
                      var d = JSON.parse(message.substring(19))
                      win.pwHelperHost = win.hostFromUrl(url.toString())
                      win.pwHelperIsNew = !!d.isNew
                      win.showPasswordHelper = true
                    } catch (e) {}
                  } else if (message === "__LUMEN_PW_BLUR__") {
                    win.showPasswordHelper = false
                  } else if (message.indexOf("__LUMEN_CRED_SAVE__:") === 0) {
                    if (!model.isPrivate && appSettings.savePasswords) {
                      try {
                        var c = JSON.parse(message.substring(20))
                        var existing = win.findLoginForHost(c.host)
                        if (!existing || existing.password !== c.password || existing.username !== c.username)
                          win.pendingSaveCred = c
                      } catch (e) {}
                    }
                  }
                }

                onPdfPrintingFinished: function(filePath, success) {
                  win.updateDownloadByPath(filePath, { state: success ? "done" : "failed", progress: 100 })
                  win.showToast(success ? "PDF сохранён в Документы" : "Ошибка сохранения PDF")
                }

                onFindTextFinished: function(result) {
                  if (index === win.activeTabIndex && result) {
                    win.findActiveMatch = result.activeMatch
                    win.findMatchCount = result.numberOfMatches
                  }
                }

                onNewWindowRequested: function(request) {
                  var target = request.requestedUrl ? request.requestedUrl.toString() : "about:blank"
                  if (appSettings.blockTrackers && lumenBridge.isAdPopupUrl(target)) {
                    win.showToast("Рекламное окно заблокировано")
                    return
                  }
                  var bg = (request.destination === WebEngineNewWindowRequest.InNewBackgroundTab)
                  win.newTab(target, model.isPrivate, bg)
                  if (bg) win.showToast("Открыто в фоновой вкладке")
                }

                onFullScreenRequested: function(request) {
                  request.accept()
                  win.isFullscreen = request.toggleOn
                  if (request.toggleOn) win.showFullScreen()
                  else win.showNormal()
                }

                onJavaScriptDialogRequested: function(request) {
                  request.accepted = true
                  win.pendingJsDialog = request
                  jsDialogMessage.text = request.message
                  jsPromptInput.text = request.defaultText || ""
                  jsPromptInput.visible = (request.type === WebEngineJavaScriptDialogRequest.DialogTypePrompt)
                  jsCancelBtn.visible = (request.type !== WebEngineJavaScriptDialogRequest.DialogTypeAlert)
                  jsDialogPopup.open()
                }

                onCertificateError: function(error) {
                  if (!error.isMainFrame) { error.rejectCertificate(); return }
                  if (!error.isOverridable) { error.rejectCertificate(); win.showToast("Небезопасный сертификат отклонён"); return }
                  error.defer()
                  win.pendingCertError = error
                  certErrorText.text = "Сертификат сайта " + error.url + " не вызывает доверия:\n" + error.description
                  certErrorPopup.open()
                }

                onFeaturePermissionRequested: function(securityOrigin, feature) {
                  win.pendingPermView = webView
                  win.pendingPermOrigin = securityOrigin.toString()
                  win.pendingPermFeature = feature
                  var fname = "доступ к устройству"
                  if (feature === WebEngineView.Geolocation) fname = "геолокацию"
                  else if (feature === WebEngineView.MediaAudioCapture) fname = "микрофон"
                  else if (feature === WebEngineView.MediaVideoCapture) fname = "камеру"
                  else if (feature === WebEngineView.MediaAudioVideoCapture) fname = "камеру и микрофон"
                  else if (feature === WebEngineView.Notifications) fname = "уведомления"
                  permText.text = "Сайт " + win.pendingPermOrigin + " запрашивает разрешение на " + fname + "."
                  permPopup.open()
                }

                onContextMenuRequested: function(request) {
                  var lUrl = request.linkUrl ? request.linkUrl.toString() : ""
                  var mUrl = request.mediaUrl ? request.mediaUrl.toString() : ""
                  var sel = request.selectedText || ""
                  if (!lUrl && !mUrl && !sel) return
                  request.accepted = true
                  win.contextLinkUrl = lUrl
                  win.contextMediaUrl = mUrl
                  win.contextIsImage = (request.mediaType === 1)
                  win.contextIsMedia = (request.mediaType === 2 || request.mediaType === 3)
                  win.contextSelectedText = sel
                  contextSheet.open()
                }
              }
            }
          }
        }
      }
    }

    Rectangle {
      visible: win.findBarVisible
      anchors.top: parent.top
      anchors.left: parent.left
      anchors.right: parent.right
      height: win.barHeight
      color: win.bgSurface
      z: 32

      Rectangle {
        anchors.fill: parent
        anchors.margins: dp(7)
        radius: dp(22)
        color: win.bgCard
        border.color: findField.activeFocus ? appSettings.accentColor : win.bgBorder
        RowLayout {
          anchors.fill: parent
          anchors.leftMargin: dp(12)
          anchors.rightMargin: dp(6)
          spacing: dp(4)
          VectorIcon {
            paths: win.ico.search
            iconColor: appSettings.accentColor
            size: dp(17)
          }
          TextField {
            id: findField
            Layout.fillWidth: true
            Layout.fillHeight: true
            placeholderText: "Найти на странице…"
            color: win.textPrimary
            placeholderTextColor: win.textMuted
            font.pixelSize: win.fontM
            background: Item {}
            onTextChanged: win.findInPage(text, true)
            onAccepted: { win.hideKeyboard(); win.findInPage(text, true) }
            Keys.onEscapePressed: win.closeFindBar()
          }
          Text {
            visible: findField.text.length > 0
            text: win.findMatchCount > 0 ? (win.findActiveMatch + "/" + win.findMatchCount) : "0"
            color: win.findMatchCount > 0 ? win.textSecondary : win.dangerColor
            font.pixelSize: win.fontS
            Layout.rightMargin: dp(4)
          }
          RoundIconButton {
            visible: findField.text.length > 0
            size: dp(34)
            iconSize: dp(15)
            iconPath: win.ico.close
            iconColor: win.textMuted
            onClicked: findField.text = ""
          }
          RoundIconButton {
            size: dp(36)
            iconSize: dp(17)
            iconPath: win.ico.chevronUp
            onClicked: { win.hideKeyboard(); win.findInPage(findField.text, false) }
          }
          RoundIconButton {
            size: dp(36)
            iconSize: dp(17)
            iconPath: win.ico.chevronDown
            onClicked: { win.hideKeyboard(); win.findInPage(findField.text, true) }
          }
          RoundIconButton {
            size: dp(36)
            iconSize: dp(17)
            iconPath: win.ico.close
            onClicked: win.closeFindBar()
          }
        }
      }
    }

    Rectangle {
      visible: win.findBarVisible && !Qt.inputMethod.visible
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: dp(16)
      width: findPillRow.implicitWidth + dp(24)
      height: dp(46)
      radius: dp(23)
      color: win.bgSurface
      border.color: win.bgBorder
      z: 32
      RowLayout {
        id: findPillRow
        anchors.centerIn: parent
        spacing: dp(8)
        RoundIconButton {
          size: dp(36)
          iconSize: dp(16)
          iconPath: win.ico.chevronUp
          onClicked: win.findInPage(findField.text, false)
        }
        Text {
          text: findField.text.length > 0 ? (win.findMatchCount > 0 ? (win.findActiveMatch + " / " + win.findMatchCount) : "0") : "Поиск"
          color: win.findMatchCount > 0 ? win.textPrimary : win.textSecondary
          font.pixelSize: win.fontS
          font.weight: Font.DemiBold
        }
        RoundIconButton {
          size: dp(36)
          iconSize: dp(16)
          iconPath: win.ico.chevronDown
          onClicked: win.findInPage(findField.text, true)
        }
        Rectangle {
          width: 1
          height: dp(20)
          color: win.bgBorder
        }
        Text {
          text: "Закрыть"
          color: appSettings.accentColor
          font.pixelSize: win.fontS
          font.weight: Font.DemiBold
          MouseArea {
            anchors.fill: parent
            anchors.margins: -dp(6)
            onClicked: win.closeFindBar()
          }
        }
      }
    }

    Rectangle {
      id: addressEditOverlay
      visible: win.addressEditMode
      anchors.fill: parent
      color: win.bgBase
      z: 35
      readonly property var suggestionModel: win.buildSuggestions(editAddressField.text)

      ColumnLayout {
        anchors.fill: parent
        spacing: 0
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: win.barHeight + dp(8)
          color: win.bgSurface
          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: dp(10)
            anchors.rightMargin: dp(8)
            spacing: dp(6)
            Rectangle {
              Layout.fillWidth: true
              Layout.preferredHeight: win.touchSize
              radius: win.touchSize / 2
              color: win.bgCardHover
              border.width: 1.5
              border.color: win.currentTab().isPrivate ? win.privateAccent : appSettings.accentColor
              RowLayout {
                anchors.fill: parent
                anchors.leftMargin: dp(8)
                anchors.rightMargin: dp(6)
                spacing: dp(6)

                Rectangle {
                  width: dp(32)
                  height: dp(32)
                  radius: dp(16)
                  color: win.searchPickerOpen ? "#2b3552" : "#182032"
                  border.color: win.searchPickerOpen ? appSettings.accentColor : win.bgBorder
                  SiteFavicon {
                    anchors.centerIn: parent
                    boxSize: dp(26)
                    boxRadius: dp(13)
                    iconSize: dp(18)
                    pageUrl: "https://" + win.searchEngineDomain(appSettings.searchEngine)
                    iconUrl: win.searchEngineIcon(appSettings.searchEngine)
                    fallbackText: appSettings.searchEngine
                    tintColor: appSettings.accentColor
                    showBox: false
                  }
                  MouseArea {
                    anchors.fill: parent
                    onClicked: win.searchPickerOpen = !win.searchPickerOpen
                  }
                }

                TextField {
                  id: editAddressField
                  Layout.fillWidth: true
                  Layout.fillHeight: true
                  placeholderText: "Поиск в " + appSettings.searchEngine + " или адрес"
                  color: win.textPrimary
                  placeholderTextColor: win.textMuted
                  font.pixelSize: win.fontM
                  selectByMouse: true
                  leftPadding: 0
                  rightPadding: 0
                  background: Item {}
                  onAccepted: { win.hideKeyboard(); win.navigate(text) }
                  Keys.onEscapePressed: win.closeAddressEditor()
                }
                RoundIconButton {
                  visible: editAddressField.text.length > 0
                  size: dp(34)
                  iconSize: dp(16)
                  iconPath: win.ico.close
                  iconColor: win.textSecondary
                  onClicked: editAddressField.text = ""
                }
                RoundIconButton {
                  visible: editAddressField.text.length === 0
                  size: dp(34)
                  iconSize: dp(16)
                  iconPath: win.ico.paste
                  iconColor: win.textSecondary
                  onClicked: editAddressField.paste()
                }
                RoundIconButton {
                  visible: editAddressField.text.length === 0
                  size: dp(34)
                  iconSize: dp(17)
                  iconPath: win.ico.qrScan
                  iconColor: appSettings.accentColor
                  onClicked: { win.closeAddressEditor(); win.openQrScanner() }
                }
                RoundIconButton {
                  visible: editAddressField.text.trim().length > 0
                  size: dp(36)
                  iconSize: dp(17)
                  iconPath: win.ico.arrowRight
                  iconColor: appSettings.accentColor
                  onClicked: { win.hideKeyboard(); win.navigate(editAddressField.text) }
                }
              }
            }
            RoundIconButton {
              size: dp(40)
              iconSize: dp(18)
              iconPath: win.ico.close
              iconColor: win.textSecondary
              onClicked: win.closeAddressEditor()
            }
          }
        }

        RowLayout {
          Layout.fillWidth: true
          Layout.margins: dp(10)
          spacing: dp(6)
          Rectangle {
            height: dp(32)
            width: engEditRow.implicitWidth + dp(18)
            radius: dp(16)
            color: win.searchPickerOpen ? appSettings.accentColor : "#22293d"
            border.color: appSettings.accentColor
            RowLayout {
              id: engEditRow
              anchors.centerIn: parent
              spacing: dp(6)
              SiteFavicon {
                boxSize: dp(16)
                boxRadius: dp(8)
                iconSize: dp(14)
                pageUrl: "https://" + win.searchEngineDomain(appSettings.searchEngine)
                iconUrl: win.searchEngineIcon(appSettings.searchEngine)
                fallbackText: appSettings.searchEngine
                tintColor: win.searchPickerOpen ? "#090b10" : appSettings.accentColor
                showBox: false
              }
              Text {
                text: appSettings.searchEngine + " ▾"
                color: win.searchPickerOpen ? "#090b10" : appSettings.accentColor
                font.pixelSize: win.fontXS
                font.weight: Font.DemiBold
              }
            }
            MouseArea {
              anchors.fill: parent
              onClicked: win.searchPickerOpen = !win.searchPickerOpen
            }
          }
          Repeater {
            model: ["://", ".ru", ".com", ".org"]
            delegate: Rectangle {
              height: dp(32)
              width: chipEditTxt.implicitWidth + dp(16)
              radius: dp(16)
              color: win.bgCard
              border.color: win.bgBorder
              Text {
                id: chipEditTxt
                anchors.centerIn: parent
                text: modelData
                color: win.textSecondary
                font.pixelSize: win.fontXS
                font.weight: Font.Medium
              }
              MouseArea {
                anchors.fill: parent
                onClicked: editAddressField.insert(editAddressField.cursorPosition, modelData)
              }
            }
          }
          Item { Layout.fillWidth: true }
        }

        Flow {
          visible: win.searchPickerOpen
          Layout.fillWidth: true
          Layout.leftMargin: dp(10)
          Layout.rightMargin: dp(10)
          Layout.bottomMargin: dp(10)
          spacing: dp(8)
          Repeater {
            model: ["DuckDuckGo", "Google", "Yandex", "Startpage", "Bing", "Wikipedia"]
            delegate: Rectangle {
              readonly property bool sel: appSettings.searchEngine === modelData
              height: dp(36)
              width: seEditRow.implicitWidth + dp(20)
              radius: dp(18)
              color: sel ? appSettings.accentColor : win.bgCard
              border.color: sel ? appSettings.accentColor : win.bgBorder
              RowLayout {
                id: seEditRow
                anchors.centerIn: parent
                spacing: dp(6)
                SiteFavicon {
                  boxSize: dp(18)
                  boxRadius: dp(9)
                  iconSize: dp(15)
                  pageUrl: "https://" + win.searchEngineDomain(modelData)
                  iconUrl: win.searchEngineIcon(modelData)
                  fallbackText: modelData
                  tintColor: sel ? "#090b10" : win.textPrimary
                  showBox: false
                }
                Text {
                  text: modelData
                  color: sel ? "#090b10" : win.textPrimary
                  font.pixelSize: win.fontXS
                  font.weight: sel ? Font.DemiBold : Font.Normal
                }
              }
              MouseArea {
                anchors.fill: parent
                onClicked: {
                  appSettings.searchEngine = modelData
                  win.syncSettingsNow()
                  win.searchPickerOpen = false
                  win.showToast("Поиск: " + modelData)
                }
              }
            }
          }
        }

        ListView {
          Layout.fillWidth: true
          Layout.fillHeight: true
          Layout.leftMargin: dp(10)
          Layout.rightMargin: dp(10)
          clip: true
          model: addressEditOverlay.suggestionModel
          spacing: dp(6)
          delegate: Rectangle {
            width: ListView.view.width
            height: dp(56)
            radius: dp(18)
            color: sugMouse.pressed ? win.bgCardHover : win.bgCard
            border.color: win.bgBorder
            scale: sugMouse.pressed ? 0.98 : 1.0
            Behavior on scale { NumberAnimation { duration: 70 } }
            RowLayout {
              anchors.fill: parent
              anchors.leftMargin: dp(14)
              anchors.rightMargin: dp(14)
              spacing: dp(12)
              Item {
                width: dp(34)
                height: dp(34)
                SiteFavicon {
                  visible: modelData.type === "bookmark" || modelData.type === "history"
                  anchors.fill: parent
                  boxSize: dp(34)
                  boxRadius: dp(17)
                  iconSize: dp(18)
                  pageUrl: modelData.url
                  fallbackText: modelData.title || modelData.url
                  tintColor: win.domainColor(modelData.url)
                }
                Rectangle {
                  visible: modelData.type !== "bookmark" && modelData.type !== "history"
                  anchors.fill: parent
                  radius: dp(17)
                  color: "#212838"
                  VectorIcon {
                    anchors.centerIn: parent
                    paths: modelData.type === "url" ? win.ico.arrowRight : win.ico.search
                    iconColor: win.textSecondary
                    size: dp(16)
                  }
                }
              }
              ColumnLayout {
                Layout.fillWidth: true
                spacing: dp(2)
                Text {
                  text: modelData.title
                  color: win.textPrimary
                  font.pixelSize: win.fontM
                  elide: Text.ElideRight
                  Layout.fillWidth: true
                }
                Text {
                  text: modelData.url
                  color: win.textMuted
                  font.pixelSize: win.fontXS
                  elide: Text.ElideMiddle
                  Layout.fillWidth: true
                }
              }
            }
            MouseArea {
              id: sugMouse
              anchors.fill: parent
              onClicked: { win.hideKeyboard(); win.navigate(modelData.url) }
            }
          }
        }
      }
    }

    Rectangle {
      visible: win.showPasswordHelper && !win.showingHome && !win.addressEditMode && !win.findBarVisible
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: (bottomBar.hidden ? dp(14) : bottomBar.height + dp(10))
      width: pwHelperRow.implicitWidth + dp(20)
      height: dp(42)
      radius: dp(21)
      color: "#1b2336"
      border.color: appSettings.accentColor
      z: 33
      RowLayout {
        id: pwHelperRow
        anchors.centerIn: parent
        spacing: dp(10)
        VectorIcon {
          paths: win.ico.key
          iconColor: appSettings.accentColor
          size: dp(15)
        }
        Text {
          visible: win.findLoginForHost(win.pwHelperHost) !== null
          text: "Подставить (" + (win.findLoginForHost(win.pwHelperHost) ? (win.findLoginForHost(win.pwHelperHost).username || "логин") : "") + ")"
          color: win.textPrimary
          font.pixelSize: win.fontXS
          font.weight: Font.DemiBold
          MouseArea {
            anchors.fill: parent
            anchors.margins: -dp(6)
            onClicked: win.fillSavedPasswordOnPage()
          }
        }
        Rectangle {
          visible: win.findLoginForHost(win.pwHelperHost) !== null
          width: 1
          height: dp(18)
          color: win.bgBorder
        }
        Text {
          text: "Создать пароль"
          color: appSettings.accentColor
          font.pixelSize: win.fontXS
          font.weight: Font.DemiBold
          MouseArea {
            anchors.fill: parent
            anchors.margins: -dp(6)
            onClicked: win.generateAndFillPasswordOnPage()
          }
        }
      }
    }

    Rectangle {
      visible: win.pendingSaveCred !== null && !win.addressEditMode
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.top: parent.top
      anchors.margins: dp(12)
      height: dp(58)
      radius: dp(20)
      color: win.bgSurface
      border.color: appSettings.accentColor
      z: 45
      RowLayout {
        anchors.fill: parent
        anchors.leftMargin: dp(14)
        anchors.rightMargin: dp(10)
        spacing: dp(8)
        VectorIcon {
          paths: win.ico.key
          iconColor: appSettings.accentColor
          size: dp(18)
        }
        ColumnLayout {
          Layout.fillWidth: true
          spacing: dp(1)
          Text {
            text: "Сохранить пароль?"
            color: win.textPrimary
            font.pixelSize: win.fontS
            font.weight: Font.DemiBold
          }
          Text {
            text: win.pendingSaveCred ? ((win.pendingSaveCred.username || "аккаунт") + " • " + win.pendingSaveCred.host) : ""
            color: win.textMuted
            font.pixelSize: win.fontXS
            elide: Text.ElideRight
            Layout.fillWidth: true
          }
        }
        PillBtn {
          text: "Нет"
          implicitHeight: dp(34)
          implicitWidth: dp(52)
          fg: win.textSecondary
          onClicked: win.pendingSaveCred = null
        }
        PillBtn {
          text: "Сохранить"
          implicitHeight: dp(34)
          implicitWidth: dp(84)
          bg: appSettings.accentColor
          fg: "#090b10"
          bold: true
          onClicked: {
            if (win.pendingSaveCred) win.saveLoginCredential(win.pendingSaveCred.host, win.pendingSaveCred.username, win.pendingSaveCred.password)
            win.pendingSaveCred = null
          }
        }
      }
    }

    Rectangle {
      visible: win.isFullscreen
      anchors.top: parent.top
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.topMargin: dp(14)
      width: fsLbl.implicitWidth + dp(32)
      height: dp(36)
      radius: dp(18)
      color: Qt.rgba(0.08, 0.1, 0.15, 0.88)
      border.color: win.bgBorder
      z: 40
      Text {
        id: fsLbl
        anchors.centerIn: parent
        text: "Выйти из полноэкранного режима"
        color: win.textPrimary
        font.pixelSize: win.fontS
      }
      MouseArea {
        anchors.fill: parent
        onClicked: { win.isFullscreen = false; win.showNormal(); if (activeView()) activeView().triggerWebAction(WebEngineView.ExitFullScreen) }
      }
    }

    Rectangle {
      id: bottomFill
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      height: bottomBar.hidden ? 0 : (win.barHeight + dp(20))
      color: win.bgSurface
      z: 24
      Behavior on height { NumberAnimation { duration: 170; easing.type: Easing.OutCubic } }
    }

    // ЕДИНСТВЕННАЯ нижняя адресная строка
    Rectangle {
      id: bottomBar
      readonly property bool hidden: win.isFullscreen || win.addressEditMode || win.findBarVisible || (win.toolbarHidden && !win.showingHome && !appSettings.alwaysShowToolbar)
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      height: win.barHeight + dp(8)
      color: win.bgSurface
      z: 25

      Rectangle {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: dp(2)
        color: "transparent"
        z: 3
        Rectangle {
          width: (activeView() && activeView().loading) ? parent.width * (activeView().loadProgress / 100) : 0
          height: parent.height
          color: win.currentTab().isPrivate ? win.privateAccent : appSettings.accentColor
          Behavior on width { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
        }
      }

      Rectangle {
        anchors.top: parent.top
        anchors.topMargin: dp(2)
        anchors.left: parent.left
        anchors.right: parent.right
        height: 1
        color: win.bgBorder
        z: 2
      }

      transform: Translate {
        y: bottomBar.hidden ? (bottomBar.height + dp(20)) : 0
        Behavior on y { NumberAnimation { duration: 170; easing.type: Easing.OutCubic } }
      }

      DragHandler {
        target: null
        onActiveChanged: {
          if (!active) {
            var dx = centroid.position.x - centroid.pressPosition.x
            var dy = centroid.position.y - centroid.pressPosition.y
            if (dy < -dp(30) && Math.abs(dy) > Math.abs(dx)) {
              win.captureTabPreview(win.activeTabIndex)
              tabsSheet.open()
            } else if (tabsModel.count > 1 && Math.abs(dx) > dp(44) && Math.abs(dx) > Math.abs(dy) * 1.3) {
              if (dx < 0) win.switchTab((win.activeTabIndex + 1) % tabsModel.count)
              else win.switchTab((win.activeTabIndex - 1 + tabsModel.count) % tabsModel.count)
            }
          }
        }
      }

      RowLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: dp(8)
        anchors.leftMargin: dp(8)
        anchors.rightMargin: dp(8)
        height: win.touchSize
        spacing: dp(4)

        RoundIconButton {
          visible: !showingHome
          size: dp(40)
          iconSize: dp(20)
          iconPath: win.ico.back
          enabled: !!activeView() && activeView().canGoBack
          onClicked: activeView().goBack()
          onPressAndHold: win.goHome()
        }

        Rectangle {
          id: addressBar
          Layout.fillWidth: true
          Layout.preferredHeight: dp(46)
          radius: dp(23)
          color: showingHome ? "#141926" : win.bgCard
          border.width: 1.2
          border.color: win.currentTab().isPrivate
                        ? Qt.rgba(0.75, 0.52, 0.99, 0.65)
                        : (addrBarMouse.pressed ? appSettings.accentColor : win.bgBorder)
          scale: addrBarMouse.pressed ? 0.985 : 1.0
          Behavior on scale { NumberAnimation { duration: 80; easing.type: Easing.OutCubic } }

          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: dp(7)
            anchors.rightMargin: dp(6)
            spacing: dp(6)

            Rectangle {
              width: dp(32)
              height: dp(32)
              radius: dp(16)
              color: showingHome ? (enginePickMouse.pressed ? "#26304a" : "#1c2438") : "transparent"
              border.color: showingHome ? win.bgBorder : "transparent"

              SiteFavicon {
                visible: showingHome
                anchors.centerIn: parent
                boxSize: dp(26)
                boxRadius: dp(13)
                iconSize: dp(18)
                pageUrl: "https://" + win.searchEngineDomain(appSettings.searchEngine)
                iconUrl: win.searchEngineIcon(appSettings.searchEngine)
                fallbackText: appSettings.searchEngine
                tintColor: appSettings.accentColor
                showBox: false
              }

              VectorIcon {
                visible: !showingHome
                anchors.centerIn: parent
                paths: win.currentTab().isPrivate ? win.ico.incognito : ((activeView() && activeView().url.toString().indexOf("https://") === 0) ? win.ico.lock : win.ico.alert)
                iconColor: win.currentTab().isPrivate ? win.privateAccent : ((activeView() && activeView().url.toString().indexOf("https://") === 0) ? win.musicColor : "#fbbf24")
                size: dp(17)
              }

              MouseArea {
                id: enginePickMouse
                anchors.fill: parent
                anchors.margins: -dp(4)
                z: 4
                onClicked: {
                  if (showingHome) searchEnginePopup.open()
                  else { win.currentBlockedCount = lumenBridge.blockedCount(); siteInfoSheet.open() }
                }
              }
            }

            Item {
              Layout.fillWidth: true
              Layout.fillHeight: true
              Text {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.right: parent.right
                text: showingHome ? ("Поиск в " + appSettings.searchEngine + " или адрес") : (win.displayUrl(win.currentTab().url) || win.currentTab().title)
                color: showingHome ? win.textMuted : win.textPrimary
                font.pixelSize: win.fontM
                elide: Text.ElideRight
              }
              MouseArea {
                id: addrBarMouse
                anchors.fill: parent
                onClicked: win.openAddressEditor()
              }
            }

            RoundIconButton {
              size: dp(34)
              iconSize: dp(17)
              iconPath: win.ico.qrScan
              iconColor: showingHome ? appSettings.accentColor : win.textSecondary
              z: 4
              onClicked: win.openQrScanner()
            }

            RoundIconButton {
              visible: !showingHome
              size: dp(34)
              iconSize: dp(16)
              iconPath: (activeView() && activeView().loading) ? win.ico.close : win.ico.refresh
              z: 4
              onClicked: { if (activeView() && activeView().loading) activeView().stop(); else if (activeView()) activeView().reload() }
            }
          }
        }

        TabBadgeButton {
          size: dp(40)
          count: tabsModel.count
          isPrivate: win.currentTab().isPrivate
          onClicked: { win.captureTabPreview(win.activeTabIndex); tabsSheet.open() }
        }
        RoundIconButton {
          size: dp(40)
          iconSize: dp(19)
          iconPath: win.ico.dots
          iconFilled: true
          onClicked: toolsSheet.open()
        }
      }
    }
  }

  Popup {
    id: searchEnginePopup
    modal: true
    focus: true
    x: dp(12)
    y: Math.max(dp(20), win.height - height - win.barHeight - dp(16))
    width: Math.min(win.width - dp(24), dp(300))
    padding: dp(12)
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#8005070c" }
    background: Rectangle {
      color: win.bgSurface
      radius: dp(22)
      border.color: win.bgBorder
      border.width: 1
    }
    contentItem: ColumnLayout {
      spacing: dp(6)
      Text {
        text: "Поисковая система"
        color: win.textMuted
        font.pixelSize: win.fontXS
        font.weight: Font.DemiBold
        font.letterSpacing: 0.8
        Layout.leftMargin: dp(6)
        Layout.bottomMargin: dp(2)
      }
      Repeater {
        model: [
          { name: "DuckDuckGo", desc: "Приватный поиск" },
          { name: "Google",     desc: "Быстрый и точный" },
          { name: "Yandex",     desc: "Поиск по СНГ" },
          { name: "Startpage",  desc: "Google без трекинга" },
          { name: "Bing",       desc: "Поиск Microsoft" },
          { name: "Wikipedia",  desc: "Энциклопедия" }
        ]
        delegate: Rectangle {
          readonly property bool sel: appSettings.searchEngine === modelData.name
          Layout.fillWidth: true
          height: dp(46)
          radius: dp(15)
          color: sePopMouse.pressed ? win.bgCardHover : (sel ? "#1d263d" : win.bgCard)
          border.color: sel ? appSettings.accentColor : "transparent"
          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: dp(10)
            anchors.rightMargin: dp(12)
            spacing: dp(10)
            SiteFavicon {
              boxSize: dp(28)
              boxRadius: dp(14)
              iconSize: dp(18)
              pageUrl: "https://" + win.searchEngineDomain(modelData.name)
              iconUrl: win.searchEngineIcon(modelData.name)
              fallbackText: modelData.name
              tintColor: appSettings.accentColor
            }
            ColumnLayout {
              Layout.fillWidth: true
              spacing: 0
              Text { text: modelData.name; color: win.textPrimary; font.pixelSize: win.fontS; font.weight: sel ? Font.DemiBold : Font.Medium }
              Text { text: modelData.desc; color: win.textMuted; font.pixelSize: dp(10) }
            }
            Rectangle {
              visible: sel
              width: dp(8)
              height: dp(8)
              radius: dp(4)
              color: appSettings.accentColor
            }
          }
          MouseArea {
            id: sePopMouse
            anchors.fill: parent
            onClicked: {
              appSettings.searchEngine = modelData.name
              win.syncSettingsNow()
              searchEnginePopup.close()
              win.showToast("Поиск: " + modelData.name)
            }
          }
        }
      }
    }
  }

  Popup {
    id: qrScannerPopup
    modal: true
    focus: true
    x: 0
    y: 0
    width: win.width
    height: win.height
    padding: 0
    closePolicy: Popup.CloseOnEscape
    background: Rectangle { color: "#05070b" }

    Connections {
      target: lumenBridge
      function onQrDecoded(text, format) {
        if (!qrScannerPopup.opened || win.qrScanResult.length > 0) return
        win.qrScanResult = text
        win.qrScanFormat = format
      }
    }

    contentItem: Item {
      anchors.fill: parent

      Loader {
        id: qrLoader
        anchors.fill: parent
        active: qrScannerPopup.opened && lumenBridge.qrScannerSupported
        source: Qt.resolvedUrl("QrScannerView.qml")
        onLoaded: {
          if (item) item.activeCamera = Qt.binding(function() { return qrScannerPopup.opened && win.qrScanResult.length === 0 })
        }
      }

      // Camera frame overlay — only when live camera is available
      Item {
        anchors.fill: parent
        visible: qrLoader.item && qrLoader.item.canUseCamera && win.qrScanResult.length === 0
        readonly property real boxSize: Math.min(parent.width * 0.68, dp(260))
        readonly property real boxX: (parent.width - boxSize) / 2
        readonly property real boxY: (parent.height - boxSize) / 2 - dp(24)

        Rectangle { x: 0; y: 0; width: parent.width; height: parent.boxY; color: "#9905070b" }
        Rectangle { x: 0; y: parent.boxY + parent.boxSize; width: parent.width; height: parent.height - (parent.boxY + parent.boxSize); color: "#9905070b" }
        Rectangle { x: 0; y: parent.boxY; width: parent.boxX; height: parent.boxSize; color: "#9905070b" }
        Rectangle { x: parent.boxX + parent.boxSize; y: parent.boxY; width: parent.width - (parent.boxX + parent.boxSize); height: parent.boxSize; color: "#9905070b" }

        Rectangle {
          x: parent.boxX
          y: parent.boxY
          width: parent.boxSize
          height: parent.boxSize
          radius: dp(22)
          color: "transparent"
          border.width: 2.5
          border.color: appSettings.accentColor

          Rectangle {
            visible: qrScannerPopup.opened
            width: parent.width - dp(24)
            x: dp(12)
            height: dp(2)
            radius: dp(1)
            color: appSettings.accentColor
            opacity: 0.85
            SequentialAnimation on y {
              running: qrScannerPopup.opened && parent.parent.visible
              loops: Animation.Infinite
              NumberAnimation { from: dp(16); to: parent.height - dp(18); duration: 1500; easing.type: Easing.InOutSine }
              NumberAnimation { from: parent.height - dp(18); to: dp(16); duration: 1500; easing.type: Easing.InOutSine }
            }
          }
        }
      }

      // Top bar only for live-camera mode (gallery UI has its own header)
      RowLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: dp(16)
        spacing: dp(10)
        visible: qrLoader.item && qrLoader.item.canUseCamera

        Rectangle {
          width: dp(42)
          height: dp(42)
          radius: dp(21)
          color: "#99111520"
          border.color: win.bgBorder
          VectorIcon { anchors.centerIn: parent; paths: win.ico.close; size: dp(19) }
          MouseArea { anchors.fill: parent; onClicked: qrScannerPopup.close() }
        }

        Text {
          text: "Сканер QR и штрихкодов"
          color: win.textPrimary
          font.pixelSize: win.fontM
          font.weight: Font.DemiBold
          horizontalAlignment: Text.AlignHCenter
          Layout.fillWidth: true
        }

        Rectangle {
          visible: qrLoader.item && qrLoader.item.hasTorch
          width: dp(42)
          height: dp(42)
          radius: dp(21)
          color: (qrLoader.item && qrLoader.item.torchOn) ? appSettings.accentColor : "#99111520"
          border.color: win.bgBorder
          VectorIcon {
            anchors.centerIn: parent
            paths: win.ico.torch
            iconColor: (qrLoader.item && qrLoader.item.torchOn) ? "#090b10" : win.textPrimary
            size: dp(18)
          }
          MouseArea { anchors.fill: parent; onClicked: if (qrLoader.item) qrLoader.item.toggleTorch() }
        }

        Rectangle {
          visible: qrLoader.item && qrLoader.item.cameraCount > 1
          width: dp(42)
          height: dp(42)
          radius: dp(21)
          color: "#99111520"
          border.color: win.bgBorder
          VectorIcon { anchors.centerIn: parent; paths: win.ico.switchCam; size: dp(18) }
          MouseArea { anchors.fill: parent; onClicked: if (qrLoader.item) qrLoader.item.switchCamera() }
        }
      }

      // Close button for gallery mode (top-right floating)
      Rectangle {
        visible: !(qrLoader.item && qrLoader.item.canUseCamera) && win.qrScanResult.length === 0
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: dp(12)
        z: 20
        width: dp(42)
        height: dp(42)
        radius: dp(21)
        color: "#cc111520"
        border.color: win.bgBorder
        VectorIcon { anchors.centerIn: parent; paths: win.ico.close; size: dp(19) }
        MouseArea { anchors.fill: parent; onClicked: qrScannerPopup.close() }
      }

      Text {
        visible: win.qrScanResult.length === 0 && qrLoader.item && qrLoader.item.canUseCamera
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: dp(42)
        text: "Наведите камеру на QR-код или штрихкод"
        color: win.textSecondary
        font.pixelSize: win.fontS
      }

      Rectangle {
        id: qrResultCard
        visible: win.qrScanResult.length > 0
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: dp(16)
        height: qrResCol.implicitHeight + dp(28)
        radius: dp(24)
        color: win.bgSurface
        border.color: win.musicColor
        border.width: 1.4

        readonly property bool isUrlResult: /^(https?:\/\/|www\.)/i.test(win.qrScanResult.trim())

        ColumnLayout {
          id: qrResCol
          anchors.fill: parent
          anchors.margins: dp(14)
          spacing: dp(10)

          RowLayout {
            Layout.fillWidth: true
            spacing: dp(8)
            Rectangle {
              height: dp(24)
              width: fmtBadge.implicitWidth + dp(14)
              radius: dp(12)
              color: "#15302a"
              Text {
                id: fmtBadge
                anchors.centerIn: parent
                text: win.qrScanFormat.length > 0 ? win.qrScanFormat : "Код"
                color: win.musicColor
                font.pixelSize: dp(10)
                font.weight: Font.Bold
              }
            }
            Text {
              text: qrResultCard.isUrlResult ? "Найдена ссылка" : "Распознано"
              color: win.textPrimary
              font.pixelSize: win.fontM
              font.weight: Font.DemiBold
              Layout.fillWidth: true
            }
            RoundIconButton {
              size: dp(32)
              iconSize: dp(15)
              iconPath: win.ico.refresh
              onClicked: { win.qrScanResult = ""; win.qrScanFormat = "" }
            }
          }

          Text {
            text: win.qrScanResult
            color: win.textSecondary
            font.pixelSize: win.fontS
            wrapMode: Text.WrapAnywhere
            maximumLineCount: 4
            elide: Text.ElideRight
            Layout.fillWidth: true
          }

          RowLayout {
            Layout.fillWidth: true
            spacing: dp(8)
            PillBtn {
              Layout.fillWidth: true
              text: "Копировать"
              bd: win.bgBorder
              onClicked: {
                win.copyToClipboard(win.qrScanResult)
                win.showToast("Скопировано")
                qrScannerPopup.close()
              }
            }
            PillBtn {
              Layout.fillWidth: true
              text: qrResultCard.isUrlResult ? "Открыть сайт" : "Найти в поиске"
              bg: appSettings.accentColor
              fg: "#090b10"
              bold: true
              onClicked: {
                var val = win.qrScanResult.trim()
                qrScannerPopup.close()
                win.navigate(val)
              }
            }
          }
        }
      }
    }
  }

  Popup {
    id: tabsSheet
    property bool showPrivateFilter: win.currentTab().isPrivate

    modal: true
    focus: true
    x: 0
    y: win.height - height
    width: win.width
    height: Math.min(win.height * 0.87, dp(660))
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#a805070c" }
    onOpened: showPrivateFilter = win.currentTab().isPrivate

    background: Rectangle {
      color: win.bgSurface
      radius: dp(26)
      border.color: win.bgBorder
      border.width: 1
    }
    enter: Transition {
      NumberAnimation { property: "y"; from: win.height; to: win.height - tabsSheet.height; duration: 200; easing.type: Easing.OutCubic }
    }
    exit: Transition {
      NumberAnimation { property: "y"; to: win.height; duration: 150; easing.type: Easing.InCubic }
    }

    function countTabs(priv) {
      var c = 0; for (var i = 0; i < tabsModel.count; ++i) if (tabsModel.get(i).isPrivate === priv) c++; return c
    }

    contentItem: ColumnLayout {
      spacing: 0
      Rectangle {
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: dp(10)
        Layout.bottomMargin: dp(8)
        width: dp(40)
        height: dp(4)
        radius: dp(2)
        color: "#3d465c"
      }

      RowLayout {
        Layout.fillWidth: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(10)
        Layout.bottomMargin: dp(10)
        spacing: dp(8)
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: dp(42)
          radius: dp(21)
          color: win.bgCard
          border.color: win.bgBorder
          Rectangle {
            height: parent.height - dp(6)
            width: (parent.width - dp(6)) / 2
            y: dp(3)
            x: tabsSheet.showPrivateFilter ? dp(3) + width : dp(3)
            radius: height / 2
            color: tabsSheet.showPrivateFilter ? "#32224d" : "#252d42"
            Behavior on x { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }
          }
          RowLayout {
            anchors.fill: parent
            spacing: 0
            Item {
              Layout.fillWidth: true
              Layout.fillHeight: true
              Text {
                anchors.centerIn: parent
                text: "Вкладки (" + tabsSheet.countTabs(false) + ")"
                color: !tabsSheet.showPrivateFilter ? win.textPrimary : win.textSecondary
                font.pixelSize: win.fontS
                font.weight: !tabsSheet.showPrivateFilter ? Font.DemiBold : Font.Normal
              }
              MouseArea {
                anchors.fill: parent
                onClicked: tabsSheet.showPrivateFilter = false
              }
            }
            Item {
              Layout.fillWidth: true
              Layout.fillHeight: true
              RowLayout {
                anchors.centerIn: parent
                spacing: dp(6)
                VectorIcon {
                  paths: win.ico.incognito
                  iconColor: tabsSheet.showPrivateFilter ? "#e9d5ff" : win.textSecondary
                  size: dp(15)
                }
                Text {
                  text: "(" + tabsSheet.countTabs(true) + ")"
                  color: tabsSheet.showPrivateFilter ? "#e9d5ff" : win.textSecondary
                  font.pixelSize: win.fontS
                  font.weight: tabsSheet.showPrivateFilter ? Font.DemiBold : Font.Normal
                }
              }
              MouseArea {
                anchors.fill: parent
                onClicked: tabsSheet.showPrivateFilter = true
              }
            }
          }
        }
        RoundIconButton {
          size: dp(40)
          iconSize: dp(18)
          iconPath: win.ico.close
          onClicked: tabsSheet.close()
        }
      }

      Flickable {
        Layout.fillWidth: true
        Layout.fillHeight: true
        clip: true
        contentWidth: width
        contentHeight: tabGrid.implicitHeight + dp(16)

        GridLayout {
          id: tabGrid
          width: parent.width - dp(24)
          x: dp(12)
          y: dp(4)
          columns: 2
          rowSpacing: dp(10)
          columnSpacing: dp(10)

          Repeater {
            model: tabsModel
            delegate: Item {
              readonly property bool matchesFilter: model.isPrivate === tabsSheet.showPrivateFilter
              visible: matchesFilter
              Layout.fillWidth: true
              Layout.preferredHeight: matchesFilter ? dp(224) : 0

              Rectangle {
                anchors.fill: parent
                radius: dp(18)
                clip: true
                color: model.isPrivate ? win.privateCard : win.bgCard
                border.color: index === win.activeTabIndex ? (model.isPrivate ? win.privateAccent : appSettings.accentColor) : win.bgBorder
                border.width: index === win.activeTabIndex ? 2 : 1
                scale: tabCardMouse.pressed ? 0.96 : 1.0
                Behavior on scale { NumberAnimation { duration: 80 } }

                ColumnLayout {
                  anchors.fill: parent
                  spacing: 0

                  Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: dp(36)
                    color: index === win.activeTabIndex ? (model.isPrivate ? "#2c1e42" : "#22293d") : "#141925"
                    RowLayout {
                      anchors.fill: parent
                      anchors.leftMargin: dp(8)
                      anchors.rightMargin: dp(4)
                      spacing: dp(6)
                      VectorIcon {
                        visible: model.isPrivate || model.url === "about:blank"
                        paths: model.isPrivate ? win.ico.incognito : win.ico.home
                        iconColor: model.isPrivate ? win.privateAccent : appSettings.accentColor
                        size: dp(14)
                      }
                      SiteFavicon {
                        visible: !model.isPrivate && model.url !== "about:blank"
                        boxSize: dp(18)
                        boxRadius: dp(9)
                        iconSize: dp(16)
                        pageUrl: model.url
                        fallbackText: win.hostFromUrl(model.url)
                        tintColor: win.domainColor(model.url)
                        showBox: false
                      }
                      Text {
                        text: model.title || "Вкладка"
                        color: win.textPrimary
                        font.pixelSize: win.fontXS
                        font.weight: Font.SemiBold
                        elide: Text.ElideRight
                        Layout.fillWidth: true
                      }
                      RoundIconButton {
                        visible: model.audible || model.muted
                        size: dp(26)
                        iconSize: dp(13)
                        iconPath: model.muted ? win.ico.mute : win.ico.volume
                        iconColor: model.muted ? win.textMuted : appSettings.accentColor
                        onClicked: win.toggleTabMute(index)
                      }
                      RoundIconButton {
                        size: dp(28)
                        iconSize: dp(13)
                        iconPath: win.ico.close
                        iconColor: win.textSecondary
                        onClicked: win.closeTab(index)
                      }
                    }
                  }

                  Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true

                    Image {
                      id: prevImg
                      anchors.fill: parent
                      fillMode: Image.PreserveAspectCrop
                      cache: false
                      asynchronous: true
                      smooth: true
                      visible: status === Image.Ready && model.previewPath.length > 0 && model.url !== "about:blank"
                      source: model.previewPath.length > 0 ? ("file://" + model.previewPath) : ""
                    }

                    Rectangle {
                      visible: prevImg.visible
                      anchors.left: parent.left
                      anchors.right: parent.right
                      anchors.bottom: parent.bottom
                      height: dp(26)
                      color: "#d90d111a"
                      RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: dp(8)
                        anchors.rightMargin: dp(8)
                        spacing: dp(5)
                        Rectangle {
                          width: dp(6)
                          height: dp(6)
                          radius: dp(3)
                          color: model.url.indexOf("https://") === 0 ? win.musicColor : "#fbbf24"
                        }
                        Text {
                          text: win.hostFromUrl(model.url)
                          color: win.textSecondary
                          font.pixelSize: dp(10)
                          elide: Text.ElideRight
                          Layout.fillWidth: true
                        }
                        VectorIcon {
                          visible: !model.loaded
                          paths: win.ico.snowflake
                          iconColor: win.musicColor
                          size: dp(11)
                        }
                      }
                    }

                    ColumnLayout {
                      visible: !prevImg.visible
                      anchors.centerIn: parent
                      width: parent.width - dp(20)
                      spacing: dp(8)

                      Rectangle {
                        Layout.alignment: Qt.AlignHCenter
                        width: dp(46)
                        height: dp(46)
                        radius: dp(23)
                        color: model.isPrivate ? "#31234a" : "#1c2336"
                        VectorIcon {
                          visible: model.isPrivate || model.url === "about:blank"
                          anchors.centerIn: parent
                          paths: model.isPrivate ? win.ico.incognito : win.ico.home
                          iconColor: model.isPrivate ? win.privateAccent : appSettings.accentColor
                          size: dp(21)
                        }
                        SiteFavicon {
                          visible: !model.isPrivate && model.url !== "about:blank"
                          anchors.centerIn: parent
                          boxSize: dp(42)
                          boxRadius: dp(21)
                          iconSize: dp(24)
                          pageUrl: model.url
                          fallbackText: win.hostFromUrl(model.url)
                          tintColor: win.domainColor(model.url)
                          showBox: false
                        }
                      }
                      Text {
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignHCenter
                        text: model.url === "about:blank"
                              ? (model.isPrivate ? "Приватная вкладка" : "Стартовая страница")
                              : win.hostFromUrl(model.url)
                        color: win.textSecondary
                        font.pixelSize: win.fontXS
                        elide: Text.ElideRight
                      }
                      Text {
                        visible: model.url !== "about:blank"
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignHCenter
                        text: model.loaded ? "Загрузка превью…" : "Заморожена в памяти"
                        color: win.textMuted
                        font.pixelSize: dp(10)
                      }
                    }
                  }
                }
                MouseArea {
                  id: tabCardMouse
                  anchors.fill: parent
                  z: -1
                  onClicked: win.switchTab(index)
                }
              }
            }
          }
        }
      }

      RowLayout {
        visible: (win.closedTabsHistory.length > 0 && !tabsSheet.showPrivateFilter) || win.loadedTabCount() > 1
        Layout.fillWidth: true
        Layout.leftMargin: dp(12)
        Layout.rightMargin: dp(12)
        Layout.topMargin: dp(6)
        spacing: dp(8)
        Rectangle {
          visible: win.closedTabsHistory.length > 0 && !tabsSheet.showPrivateFilter
          Layout.fillWidth: true
          Layout.preferredHeight: dp(38)
          radius: dp(19)
          color: win.bgCard
          border.color: win.bgBorder
          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: dp(12)
            anchors.rightMargin: dp(12)
            spacing: dp(8)
            VectorIcon { paths: win.ico.undo; iconColor: appSettings.accentColor; size: dp(15) }
            Text {
              text: win.closedTabsHistory.length ? (win.closedTabsHistory[0].title || win.hostFromUrl(win.closedTabsHistory[0].url)) : ""
              color: win.textPrimary
              font.pixelSize: win.fontXS
              elide: Text.ElideRight
              Layout.fillWidth: true
            }
          }
          MouseArea {
            anchors.fill: parent
            onClicked: win.restoreClosedTab(0)
          }
        }
        Rectangle {
          visible: win.loadedTabCount() > 1
          Layout.preferredWidth: memBtnRow.implicitWidth + dp(24)
          Layout.preferredHeight: dp(38)
          radius: dp(19)
          color: win.bgCard
          border.color: win.bgBorder
          RowLayout {
            id: memBtnRow
            anchors.centerIn: parent
            spacing: dp(6)
            VectorIcon { paths: win.ico.snowflake; iconColor: win.musicColor; size: dp(14) }
            Text { text: "Сбросить фон"; color: win.textSecondary; font.pixelSize: win.fontXS }
          }
          MouseArea {
            anchors.fill: parent
            onClicked: win.unloadBackgroundTabs()
          }
        }
      }

      RowLayout {
        Layout.fillWidth: true
        Layout.margins: dp(12)
        spacing: dp(10)
        PillBtn {
          Layout.fillWidth: true
          implicitHeight: dp(46)
          text: tabsSheet.showPrivateFilter ? "Закрыть приватные" : "Закрыть другие"
          fg: win.textSecondary
          bd: win.bgBorder
          onClicked: { if (tabsSheet.showPrivateFilter) win.closeAllPrivateTabs(); else win.closeOtherTabs(); tabsSheet.close() }
        }
        PillBtn {
          Layout.fillWidth: true
          implicitHeight: dp(46)
          text: tabsSheet.showPrivateFilter ? "+ Приватная" : "+ Новая"
          bg: tabsSheet.showPrivateFilter ? win.privateAccent : appSettings.accentColor
          fg: "#090b10"
          bold: true
          onClicked: win.newTab("about:blank", tabsSheet.showPrivateFilter, false)
        }
      }
    }
  }

  Popup {
    id: toolsSheet
    modal: true
    focus: true
    x: 0
    y: win.height - height
    width: win.width
    height: Math.min(win.height * 0.85, dp(590))
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#a805070c" }
    background: Rectangle { color: win.bgSurface; radius: dp(26); border.color: win.bgBorder; border.width: 1 }
    enter: Transition {
      NumberAnimation { property: "y"; from: win.height; to: win.height - toolsSheet.height; duration: 200; easing.type: Easing.OutCubic }
    }
    exit: Transition {
      NumberAnimation { property: "y"; to: win.height; duration: 150; easing.type: Easing.InCubic }
    }

    contentItem: ColumnLayout {
      spacing: 0
      Rectangle { Layout.alignment: Qt.AlignHCenter; Layout.topMargin: dp(10); Layout.bottomMargin: dp(8); width: dp(40); height: dp(4); radius: dp(2); color: "#3d465c" }

      Rectangle {
        Layout.fillWidth: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(14)
        Layout.bottomMargin: dp(10)
        Layout.preferredHeight: dp(50)
        radius: dp(25)
        color: win.bgCard
        border.color: win.bgBorder
        RowLayout {
          anchors.fill: parent
          anchors.leftMargin: dp(6)
          anchors.rightMargin: dp(6)
          spacing: dp(2)
          RoundIconButton { size: dp(40); iconSize: dp(18); iconPath: win.ico.home; iconColor: showingHome ? appSettings.accentColor : win.textPrimary; onClicked: { win.goHome(); toolsSheet.close() } }
          RoundIconButton { size: dp(40); iconSize: dp(18); iconPath: win.ico.back; enabled: !showingHome && !!activeView() && activeView().canGoBack; onClicked: { activeView().goBack(); toolsSheet.close() } }
          RoundIconButton { size: dp(40); iconSize: dp(18); iconPath: win.ico.forward; enabled: !showingHome && !!activeView() && activeView().canGoForward; onClicked: { activeView().goForward(); toolsSheet.close() } }
          RoundIconButton { size: dp(40); iconSize: dp(18); iconPath: win.ico.refresh; enabled: !showingHome && !!activeView(); onClicked: { activeView().reload(); toolsSheet.close() } }
          RoundIconButton { size: dp(40); iconSize: dp(18); iconPath: win.ico.star; iconFilled: win.isCurrentBookmarked(); iconColor: win.isCurrentBookmarked() ? appSettings.accentColor : win.textPrimary; enabled: !showingHome; onClicked: { win.toggleCurrentBookmark(); toolsSheet.close() } }
          RoundIconButton { size: dp(40); iconSize: dp(18); iconPath: win.ico.copy; enabled: !showingHome; onClicked: { win.copyCurrentUrl(); toolsSheet.close() } }
          Item { Layout.fillWidth: true }
          RoundIconButton { size: dp(38); iconSize: dp(17); iconPath: win.ico.close; onClicked: toolsSheet.close() }
        }
      }

      ScrollView {
        id: toolsScroll
        Layout.fillWidth: true
        Layout.fillHeight: true
        clip: true
        ScrollBar.vertical.policy: ScrollBar.AsNeeded
        ColumnLayout {
          width: toolsScroll.availableWidth
          spacing: 0

          GridLayout {
            Layout.fillWidth: true
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(4)
            columns: 4
            rowSpacing: dp(10)
            columnSpacing: dp(10)
            Repeater {
              model: [
                { icon: win.ico.star,      label: "Закладки", action: "bookmarks" },
                { icon: win.ico.clock,     label: "История",  action: "history" },
                { icon: win.ico.download,  label: "Загрузки", action: "downloads" },
                { icon: win.ico.search,    label: "Найти",    action: "find" },
                { icon: win.ico.book,      label: "Читалка",  action: "reader" },
                { icon: win.ico.moon,      label: "Ночной",   action: "dark" },
                { icon: win.ico.desktop,   label: "Для ПК",   action: "desktop" },
                { icon: win.ico.incognito, label: "Приватная",action: "private" }
              ]
              delegate: Item {
                Layout.fillWidth: true
                Layout.preferredHeight: dp(78)
                readonly property bool isActive: (modelData.action === "reader" && appSettings.readerMode) || (modelData.action === "dark" && win.forceDark) || (modelData.action === "desktop" && win.desktopMode)
                Rectangle {
                  anchors.fill: parent
                  radius: dp(20)
                  color: actMouse.pressed ? win.bgCardHover : (isActive ? "#1e273d" : win.bgCard)
                  border.color: isActive ? appSettings.accentColor : win.bgBorder
                  border.width: isActive ? 1.5 : 1
                  scale: actMouse.pressed ? 0.93 : 1.0
                  Behavior on scale { NumberAnimation { duration: 80 } }
                  ColumnLayout {
                    anchors.centerIn: parent
                    spacing: dp(7)
                    VectorIcon { Layout.alignment: Qt.AlignHCenter; paths: modelData.icon; size: dp(20); iconColor: isActive ? appSettings.accentColor : win.textPrimary }
                    Text { Layout.alignment: Qt.AlignHCenter; text: modelData.label; color: isActive ? win.textPrimary : win.textSecondary; font.pixelSize: win.fontXS }
                  }
                  Rectangle {
                    visible: modelData.action === "downloads" && win.activeDownloadCount() > 0
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.margins: dp(6)
                    width: dp(18)
                    height: dp(18)
                    radius: dp(9)
                    color: appSettings.accentColor
                    Text { anchors.centerIn: parent; text: win.activeDownloadCount(); color: "#090b10"; font.pixelSize: dp(10); font.weight: Font.Bold }
                  }
                  MouseArea {
                    id: actMouse
                    anchors.fill: parent
                    onClicked: {
                      switch (modelData.action) {
                      case "bookmarks": librarySheet.activeSection = 0; librarySheet.open(); toolsSheet.close(); break
                      case "history": librarySheet.activeSection = 1; librarySheet.open(); toolsSheet.close(); break
                      case "downloads": downloadsSheet.open(); toolsSheet.close(); break
                      case "find": if (!showingHome) { toolsSheet.close(); win.openFindBar() } else win.showToast("Откройте страницу"); break
                      case "reader": appSettings.readerMode = !appSettings.readerMode; win.syncSettingsNow(); win.applyPagePreferences(); win.showToast(appSettings.readerMode ? "Режим чтения включён" : "Режим чтения выключен"); break
                      case "dark": win.forceDark = !win.forceDark; win.applyPagePreferences(); win.showToast(win.forceDark ? "Ночной режим включён" : "Ночной режим выключен"); break
                      case "desktop": win.desktopMode = !win.desktopMode; if (!showingHome && activeView()) activeView().reload(); win.showToast(win.desktopMode ? "Версия для ПК" : "Мобильная версия"); toolsSheet.close(); break
                      case "private": win.newTab("about:blank", true, false); toolsSheet.close(); break
                      }
                    }
                  }
                }
              }
            }
          }

          Rectangle {
            visible: appSettings.readerMode
            Layout.fillWidth: true
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(12)
            Layout.preferredHeight: dp(52)
            radius: dp(20)
            color: win.bgCard
            border.color: win.bgBorder
            RowLayout {
              anchors.fill: parent
              anchors.leftMargin: dp(12)
              anchors.rightMargin: dp(10)
              spacing: dp(6)
              Text { text: "Читалка:"; color: win.textSecondary; font.pixelSize: win.fontS }
              Repeater {
                model: [{ id: "light", label: "Светлая" }, { id: "sepia", label: "Сепия" }, { id: "dark", label: "Тёмная" }]
                delegate: Rectangle {
                  height: dp(32)
                  width: themeLbl.implicitWidth + dp(16)
                  radius: dp(16)
                  color: appSettings.readerTheme === modelData.id ? appSettings.accentColor : "#232a3b"
                  Text { id: themeLbl; anchors.centerIn: parent; text: modelData.label; color: appSettings.readerTheme === modelData.id ? "#090b10" : win.textPrimary; font.pixelSize: win.fontXS; font.weight: Font.Medium }
                  MouseArea { anchors.fill: parent; onClicked: { appSettings.readerTheme = modelData.id; win.syncSettingsNow(); win.applyPagePreferences() } }
                }
              }
              Item { Layout.fillWidth: true }
              RoundIconButton { size: dp(34); iconSize: dp(15); iconPath: win.ico.minus; onClicked: { appSettings.readerFontSize = Math.max(14, appSettings.readerFontSize - 2); win.syncSettingsNow(); win.applyPagePreferences() } }
              RoundIconButton { size: dp(34); iconSize: dp(15); iconPath: win.ico.plus; onClicked: { appSettings.readerFontSize = Math.min(28, appSettings.readerFontSize + 2); win.syncSettingsNow(); win.applyPagePreferences() } }
            }
          }

          RowLayout {
            visible: !showingHome
            Layout.fillWidth: true
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(12)
            spacing: dp(8)
            PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "Перевести"; bd: win.bgBorder; onClicked: { win.translateCurrentPage(); toolsSheet.close() } }
            PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "В PDF"; bd: win.bgBorder; onClicked: { win.saveCurrentPageAsPdf(); toolsSheet.close() } }
            Button {
              Layout.preferredWidth: dp(46)
              implicitHeight: dp(46)
              flat: true
              background: Rectangle {
                radius: dp(23)
                color: win.bgCard
                border.color: win.currentTab().muted ? appSettings.accentColor : win.bgBorder
              }
              contentItem: Item {
                VectorIcon {
                  anchors.centerIn: parent
                  paths: win.currentTab().muted ? win.ico.mute : win.ico.volume
                  iconColor: win.currentTab().muted ? appSettings.accentColor : win.textPrimary
                  size: dp(17)
                }
              }
              onClicked: win.toggleTabMute(win.activeTabIndex)
            }
            Button {
              Layout.preferredWidth: dp(46)
              implicitHeight: dp(46)
              flat: true
              background: Rectangle {
                radius: dp(23)
                color: win.bgCard
                border.color: win.bgBorder
              }
              contentItem: Item {
                VectorIcon {
                  anchors.centerIn: parent
                  paths: win.ico.arrowUp
                  iconColor: win.textPrimary
                  size: dp(17)
                }
              }
              onClicked: { win.scrollPageToTop(); toolsSheet.close() }
            }
          }

          Rectangle {
            Layout.fillWidth: true
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(12)
            Layout.preferredHeight: dp(50)
            radius: dp(25)
            color: win.bgCard
            border.color: win.bgBorder
            RowLayout {
              anchors.fill: parent
              anchors.leftMargin: dp(10)
              anchors.rightMargin: dp(10)
              Text { text: "Масштаб"; color: win.textSecondary; font.pixelSize: win.fontS; Layout.leftMargin: dp(8) }
              Item { Layout.fillWidth: true }
              RoundIconButton { size: dp(36); iconSize: dp(16); iconPath: win.ico.minus; onClicked: win.stepPageZoom(-0.1) }
              Text { text: Math.round(appSettings.pageZoom * 100) + "%"; color: win.textPrimary; font.pixelSize: win.fontM; font.weight: Font.DemiBold; horizontalAlignment: Text.AlignHCenter; Layout.preferredWidth: dp(54); MouseArea { anchors.fill: parent; onClicked: win.resetPageZoom() } }
              RoundIconButton { size: dp(36); iconSize: dp(16); iconPath: win.ico.plus; onClicked: win.stepPageZoom(0.1) }
            }
          }

          ColumnLayout {
            Layout.fillWidth: true
            Layout.leftMargin: dp(14)
            Layout.rightMargin: dp(14)
            Layout.topMargin: dp(10)
            Layout.bottomMargin: dp(20)
            spacing: dp(8)
            PillBtn {
              visible: !showingHome
              Layout.fillWidth: true
              implicitHeight: dp(48)
              align: Text.AlignLeft
              bd: win.bgBorder
              text: "+  Добавить на главный экран"
              onClicked: {
                var iconU = activeView() && activeView().icon ? activeView().icon.toString() : ""
                win.openAddSiteDialog(win.currentTab().title, win.currentTab().url, "", iconU)
                toolsSheet.close()
              }
            }
            Rectangle {
              Layout.fillWidth: true
              Layout.preferredHeight: dp(50)
              radius: dp(25)
              color: setBtnMouse.pressed ? win.bgCardHover : "#1a2030"
              border.color: win.bgBorder
              RowLayout {
                anchors.fill: parent
                anchors.leftMargin: dp(16)
                anchors.rightMargin: dp(16)
                spacing: dp(10)
                VectorIcon { paths: win.ico.settings; iconColor: appSettings.accentColor; size: dp(18) }
                Text { text: "Настройки"; color: win.textPrimary; font.pixelSize: win.fontS; font.weight: Font.DemiBold; Layout.fillWidth: true }
                VectorIcon { paths: win.ico.forward; iconColor: win.textMuted; size: dp(16) }
              }
              MouseArea { id: setBtnMouse; anchors.fill: parent; onClicked: { settingsSheet.open(); toolsSheet.close() } }
            }
          }
        }
      }
    }
  }

  Popup {
    id: librarySheet
    property int activeSection: 0
    property string filterText: ""

    modal: true
    focus: true
    x: 0
    y: win.height - height
    width: win.width
    height: Math.min(win.height * 0.80, dp(600))
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#a805070c" }
    onOpened: { filterText = ""; libSearchInput.text = "" }
    background: Rectangle { color: win.bgSurface; radius: dp(26); border.color: win.bgBorder; border.width: 1 }
    enter: Transition { NumberAnimation { property: "y"; from: win.height; to: win.height - librarySheet.height; duration: 200; easing.type: Easing.OutCubic } }
    exit: Transition { NumberAnimation { property: "y"; to: win.height; duration: 150; easing.type: Easing.InCubic } }

    function filteredItems() {
      var source = activeSection === 0 ? (appSettings.bookmarks || []) : (appSettings.history || [])
      var q = filterText.trim().toLowerCase()
      if (!q.length) return source
      var out = []
      for (var i = 0; i < source.length; ++i) {
        var it = source[i]
        if ((it.title || "").toLowerCase().indexOf(q) >= 0 || (it.url || "").toLowerCase().indexOf(q) >= 0) out.push(it)
      }
      return out
    }

    contentItem: ColumnLayout {
      spacing: 0
      Rectangle { Layout.alignment: Qt.AlignHCenter; Layout.topMargin: dp(10); Layout.bottomMargin: dp(8); width: dp(40); height: dp(4); radius: dp(2); color: "#3d465c" }
      RowLayout {
        Layout.fillWidth: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(10)
        Layout.bottomMargin: dp(10)
        spacing: dp(8)
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: dp(42)
          radius: dp(21)
          color: win.bgCard
          border.color: win.bgBorder
          Rectangle { height: parent.height - dp(6); width: (parent.width - dp(6)) / 2; y: dp(3); x: librarySheet.activeSection === 1 ? dp(3) + width : dp(3); radius: height / 2; color: "#252d42"; Behavior on x { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } } }
          RowLayout {
            anchors.fill: parent
            spacing: 0
            Item {
              Layout.fillWidth: true
              Layout.fillHeight: true
              RowLayout { anchors.centerIn: parent; spacing: dp(6); VectorIcon { paths: win.ico.star; filled: librarySheet.activeSection === 0; iconColor: librarySheet.activeSection === 0 ? win.textPrimary : win.textSecondary; size: dp(14) } Text { text: "Закладки"; color: librarySheet.activeSection === 0 ? win.textPrimary : win.textSecondary; font.pixelSize: win.fontS; font.weight: librarySheet.activeSection === 0 ? Font.DemiBold : Font.Normal } }
              MouseArea { anchors.fill: parent; onClicked: librarySheet.activeSection = 0 }
            }
            Item {
              Layout.fillWidth: true
              Layout.fillHeight: true
              RowLayout { anchors.centerIn: parent; spacing: dp(6); VectorIcon { paths: win.ico.clock; iconColor: librarySheet.activeSection === 1 ? win.textPrimary : win.textSecondary; size: dp(14) } Text { text: "История"; color: librarySheet.activeSection === 1 ? win.textPrimary : win.textSecondary; font.pixelSize: win.fontS; font.weight: librarySheet.activeSection === 1 ? Font.DemiBold : Font.Normal } }
              MouseArea { anchors.fill: parent; onClicked: librarySheet.activeSection = 1 }
            }
          }
        }
        PillBtn { visible: librarySheet.activeSection === 1 && (appSettings.history || []).length > 0; text: "Очистить"; implicitHeight: dp(36); implicitWidth: dp(78); bg: "transparent"; fg: win.dangerColor; onClicked: { appSettings.history = []; win.syncSettingsNow(); win.showToast("История очищена") } }
        RoundIconButton { size: dp(38); iconSize: dp(17); iconPath: win.ico.close; onClicked: librarySheet.close() }
      }

      Rectangle {
        Layout.fillWidth: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(14)
        Layout.bottomMargin: dp(10)
        Layout.preferredHeight: dp(42)
        radius: dp(21)
        color: win.bgCard
        border.color: libSearchInput.activeFocus ? appSettings.accentColor : win.bgBorder
        RowLayout {
          anchors.fill: parent
          anchors.leftMargin: dp(14)
          anchors.rightMargin: dp(6)
          spacing: dp(8)
          VectorIcon { paths: win.ico.search; iconColor: win.textMuted; size: dp(16) }
          TextField { id: libSearchInput; Layout.fillWidth: true; Layout.fillHeight: true; placeholderText: librarySheet.activeSection === 0 ? "Поиск в закладках…" : "Поиск в истории…"; color: win.textPrimary; placeholderTextColor: win.textMuted; font.pixelSize: win.fontS; background: Item { } onTextChanged: librarySheet.filterText = text }
          RoundIconButton { size: dp(32); iconSize: dp(14); iconPath: win.ico.close; visible: libSearchInput.text.length > 0; onClicked: libSearchInput.text = "" }
        }
      }

      ListView {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(14)
        Layout.bottomMargin: dp(12)
        clip: true
        model: librarySheet.filteredItems()
        spacing: dp(6)
        delegate: Rectangle {
          width: ListView.view.width
          height: dp(62)
          radius: dp(18)
          color: libItemMouse.pressed ? win.bgCardHover : win.bgCard
          border.color: win.bgBorder
          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: dp(12)
            anchors.rightMargin: dp(8)
            spacing: dp(10)
            SiteFavicon {
              boxSize: dp(36)
              boxRadius: dp(18)
              iconSize: dp(20)
              pageUrl: modelData.url
              fallbackText: modelData.title || win.hostFromUrl(modelData.url)
              tintColor: win.domainColor(modelData.url)
            }
            ColumnLayout {
              Layout.fillWidth: true
              spacing: dp(2)
              Text { text: modelData.title || modelData.url; color: win.textPrimary; font.pixelSize: win.fontM; elide: Text.ElideRight; Layout.fillWidth: true }
              Text { text: librarySheet.activeSection === 1 && modelData.time ? Qt.formatDateTime(new Date(modelData.time), "dd.MM hh:mm") + " • " + win.hostFromUrl(modelData.url) : win.hostFromUrl(modelData.url); color: win.textMuted; font.pixelSize: win.fontXS; elide: Text.ElideRight; Layout.fillWidth: true }
            }
            RoundIconButton { size: dp(36); iconSize: dp(16); iconPath: win.ico.external; iconColor: win.textSecondary; onClicked: { win.newTab(modelData.url, win.currentTab().isPrivate, false); librarySheet.close() } }
            RoundIconButton { size: dp(36); iconSize: dp(16); iconPath: win.ico.close; iconColor: win.textMuted; onClicked: { if (librarySheet.activeSection === 0) win.removeBookmark(modelData.url); else win.removeHistoryItem(modelData.url, modelData.time) } }
          }
          MouseArea { id: libItemMouse; anchors.fill: parent; z: -1; onClicked: { win.openLink(modelData.url, win.currentTab().isPrivate); librarySheet.close() } }
        }
        Text { visible: parent.count === 0; anchors.centerIn: parent; text: librarySheet.filterText.length ? "Ничего не найдено" : (librarySheet.activeSection === 0 ? "Нет закладок" : "История пуста"); color: win.textMuted; font.pixelSize: win.fontM }
      }
    }
  }

  Popup {
    id: downloadsSheet
    property string categoryFilter: "all"

    modal: true
    focus: true
    x: 0
    y: win.height - height
    width: win.width
    height: Math.min(win.height * 0.76, dp(540))
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#a805070c" }
    background: Rectangle { color: win.bgSurface; radius: dp(26); border.color: win.bgBorder; border.width: 1 }
    enter: Transition { NumberAnimation { property: "y"; from: win.height; to: win.height - downloadsSheet.height; duration: 200; easing.type: Easing.OutCubic } }
    exit: Transition { NumberAnimation { property: "y"; to: win.height; duration: 150; easing.type: Easing.InCubic } }

    function filteredDownloads() {
      if (categoryFilter === "all") return win.downloads
      var res = []; for (var i = 0; i < win.downloads.length; ++i) if (win.downloads[i].category === categoryFilter) res.push(win.downloads[i]); return res
    }

    contentItem: ColumnLayout {
      spacing: 0
      Rectangle { Layout.alignment: Qt.AlignHCenter; Layout.topMargin: dp(10); width: dp(40); height: dp(4); radius: dp(2); color: "#3d465c" }
      RowLayout {
        Layout.fillWidth: true
        Layout.leftMargin: dp(18)
        Layout.rightMargin: dp(12)
        Layout.topMargin: dp(10)
        Layout.bottomMargin: dp(10)
        Text { text: "Загрузки"; color: win.textPrimary; font.pixelSize: win.fontXL; font.weight: Font.DemiBold; Layout.fillWidth: true }
        PillBtn { visible: win.downloads.length > 0; text: "Очистить"; implicitHeight: dp(36); implicitWidth: dp(78); bg: "transparent"; fg: win.dangerColor; onClicked: win.clearFinishedDownloads() }
        RoundIconButton { size: dp(38); iconSize: dp(17); iconPath: win.ico.close; onClicked: downloadsSheet.close() }
      }

      ListView {
        Layout.fillWidth: true
        Layout.preferredHeight: dp(44)
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(14)
        Layout.bottomMargin: dp(8)
        orientation: ListView.Horizontal
        spacing: dp(10)
        clip: true
        model: [
          { id: "all",       icon: "",               label: "Все",       col: appSettings.accentColor },
          { id: "music",     icon: win.ico.music,    label: "Музыка",    col: win.musicColor },
          { id: "pictures",  icon: win.ico.image,    label: "Картинки",  col: win.pictureColor },
          { id: "documents", icon: win.ico.file,     label: "Документы", col: win.docColor },
          { id: "downloads", icon: win.ico.download, label: "Загрузки",  col: appSettings.accentColor }
        ]
        delegate: Rectangle {
          readonly property bool sel: downloadsSheet.categoryFilter === modelData.id
          height: dp(38)
          width: dlFltRow.implicitWidth + dp(26)
          radius: dp(19)
          color: sel ? modelData.col : win.bgCard
          border.color: sel ? "transparent" : win.bgBorder
          RowLayout {
            id: dlFltRow
            anchors.centerIn: parent
            spacing: dp(7)
            VectorIcon { visible: modelData.icon.length > 0; paths: modelData.icon; iconColor: sel ? "#090b10" : modelData.col; size: dp(14) }
            Text { text: modelData.label; color: sel ? "#090b10" : win.textPrimary; font.pixelSize: win.fontS; font.weight: sel ? Font.DemiBold : Font.Normal }
          }
          MouseArea { anchors.fill: parent; onClicked: downloadsSheet.categoryFilter = modelData.id }
        }
      }

      Rectangle { Layout.fillWidth: true; height: 1; color: win.bgBorder; opacity: 0.6 }

      ListView {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.margins: dp(12)
        clip: true
        model: downloadsSheet.filteredDownloads()
        spacing: dp(10)
        delegate: Rectangle {
          width: ListView.view.width
          height: dp(84)
          radius: dp(20)
          color: dlCardMouse.pressed ? win.bgCardHover : win.bgCard
          readonly property color catCol: win.folderColor(modelData.category)
          border.color: Qt.rgba(catCol.r, catCol.g, catCol.b, 0.35)
          RowLayout {
            anchors.fill: parent
            anchors.margins: dp(12)
            spacing: dp(12)
            Rectangle {
              width: dp(42)
              height: dp(42)
              radius: dp(14)
              color: Qt.rgba(catCol.r, catCol.g, catCol.b, 0.16)
              VectorIcon { anchors.centerIn: parent; paths: win.folderIcon(modelData.category); iconColor: catCol; size: dp(18) }
            }
            ColumnLayout {
              Layout.fillWidth: true
              spacing: dp(5)
              Text { text: modelData.filename; color: win.textPrimary; font.pixelSize: win.fontM; font.weight: Font.Medium; elide: Text.ElideMiddle; Layout.fillWidth: true }
              Text { text: win.folderLabel(modelData.category) + "  •  " + (modelData.state === "done" ? (modelData.total > 0 ? "Готово (" + win.formatBytes(modelData.total) + ")" : "Готово") : modelData.state === "failed" ? "Отменено" : modelData.state === "paused" ? "Пауза " + modelData.progress + "%" : (win.formatBytes(modelData.received) + (modelData.total > 0 ? " / " + win.formatBytes(modelData.total) : "") + " (" + modelData.progress + "%)")); color: modelData.state === "done" ? catCol : (modelData.state === "failed" ? win.dangerColor : win.textSecondary); font.pixelSize: win.fontXS; Layout.fillWidth: true }
              Rectangle {
                visible: modelData.state !== "done"
                Layout.fillWidth: true
                height: dp(4)
                radius: dp(2)
                color: "#252c3d"
                Rectangle { width: parent.width * Math.max(0, Math.min(1, modelData.progress / 100)); height: parent.height; radius: dp(2); color: modelData.state === "failed" ? win.dangerColor : catCol }
              }
            }
            RoundIconButton { visible: modelData.state === "active" || modelData.state === "paused"; size: dp(36); iconSize: dp(15); iconPath: modelData.state === "paused" ? win.ico.play : win.ico.pause; onClicked: win.toggleDownloadPause(modelData.id) }
            RoundIconButton { visible: modelData.state === "active" || modelData.state === "paused"; size: dp(36); iconSize: dp(16); iconPath: win.ico.close; iconColor: win.dangerColor; onClicked: win.cancelDownload(modelData.id) }
            RoundIconButton { visible: modelData.state === "done"; size: dp(36); iconSize: dp(16); iconPath: win.ico.external; iconColor: win.textSecondary; onClicked: { if (!lumenBridge.openFileExternally(modelData.fullPath)) win.showToast("Сохранено: " + modelData.fullPath) } }
          }
          MouseArea { id: dlCardMouse; anchors.fill: parent; z: -1; onClicked: { if (modelData.state === "done" && !lumenBridge.openFileExternally(modelData.fullPath)) win.showToast("Путь: " + modelData.fullPath) } }
        }
        Text { visible: parent.count === 0; anchors.centerIn: parent; text: "В этой папке пока пусто"; color: win.textMuted; font.pixelSize: win.fontM }
      }
    }
  }

  Popup {
    id: siteInfoSheet
    modal: true
    focus: true
    x: dp(14)
    y: Math.max(dp(20), win.height - height - win.barHeight - dp(18))
    width: win.width - dp(28)
    height: siteInfoCol.implicitHeight + dp(32)
    padding: dp(16)
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#9005070c" }
    background: Rectangle { color: win.bgSurface; radius: dp(24); border.color: win.bgBorder; border.width: 1 }

    readonly property string urlStr: win.currentTab().url || ""
    readonly property bool isHttps: urlStr.indexOf("https://") === 0

    contentItem: ColumnLayout {
      id: siteInfoCol
      spacing: dp(12)
      RowLayout {
        Layout.fillWidth: true
        spacing: dp(10)
        Rectangle {
          width: dp(40)
          height: dp(40)
          radius: dp(14)
          color: siteInfoSheet.isHttps ? "#14302a" : "#332814"
          VectorIcon { anchors.centerIn: parent; paths: siteInfoSheet.isHttps ? win.ico.lock : win.ico.alert; iconColor: siteInfoSheet.isHttps ? win.musicColor : "#fbbf24"; size: dp(18) }
        }
        ColumnLayout {
          Layout.fillWidth: true
          spacing: dp(2)
          Text { text: siteInfoSheet.isHttps ? "Защищённое соединение" : "Обычное соединение"; color: siteInfoSheet.isHttps ? win.musicColor : "#fbbf24"; font.pixelSize: win.fontM; font.weight: Font.DemiBold }
          Text { text: siteInfoSheet.urlStr; color: win.textMuted; font.pixelSize: win.fontXS; elide: Text.ElideMiddle; Layout.fillWidth: true }
        }
        RoundIconButton { size: dp(34); iconSize: dp(16); iconPath: win.ico.close; onClicked: siteInfoSheet.close() }
      }
      Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: dp(38)
        radius: dp(19)
        color: win.bgCard
        border.color: win.bgBorder
        RowLayout {
          anchors.fill: parent
          anchors.leftMargin: dp(12)
          anchors.rightMargin: dp(12)
          spacing: dp(8)
          VectorIcon { paths: win.ico.shield; iconColor: appSettings.blockTrackers ? win.musicColor : win.textMuted; size: dp(15) }
          Text { text: appSettings.blockTrackers ? ("Защита активна • Заблокировано: " + win.currentBlockedCount) : "Блокировка рекламы отключена"; color: appSettings.blockTrackers ? win.musicColor : win.textMuted; font.pixelSize: win.fontXS; Layout.fillWidth: true }
        }
      }
      RowLayout {
        Layout.fillWidth: true
        spacing: dp(8)
        PillBtn { Layout.fillWidth: true; text: "Копировать"; bd: win.bgBorder; onClicked: { win.copyCurrentUrl(); siteInfoSheet.close() } }
        PillBtn { Layout.fillWidth: true; text: win.desktopMode ? "Мобильный" : "Для ПК"; bg: win.desktopMode ? "#1f2940" : win.bgCard; fg: win.desktopMode ? appSettings.accentColor : win.textPrimary; bd: win.desktopMode ? appSettings.accentColor : win.bgBorder; onClicked: { win.desktopMode = !win.desktopMode; if (!showingHome && activeView()) activeView().reload(); siteInfoSheet.close() } }
        Button {
          Layout.preferredWidth: dp(46)
          implicitHeight: dp(42)
          flat: true
          background: Rectangle {
            radius: dp(21)
            color: win.currentTab().muted ? "#1f2940" : win.bgCard
            border.color: win.currentTab().muted ? appSettings.accentColor : win.bgBorder
          }
          contentItem: Item {
            VectorIcon {
              anchors.centerIn: parent
              paths: win.currentTab().muted ? win.ico.mute : win.ico.volume
              iconColor: win.currentTab().muted ? appSettings.accentColor : win.textPrimary
              size: dp(16)
            }
          }
          onClicked: win.toggleTabMute(win.activeTabIndex)
        }
      }
      RowLayout {
        Layout.fillWidth: true
        Text { text: "Масштаб сайта"; color: win.textSecondary; font.pixelSize: win.fontS; Layout.fillWidth: true }
        RoundIconButton { size: dp(36); iconSize: dp(15); iconPath: win.ico.minus; onClicked: win.stepPageZoom(-0.1) }
        Text { text: Math.round(appSettings.pageZoom * 100) + "%"; color: win.textPrimary; font.pixelSize: win.fontS; font.weight: Font.DemiBold; MouseArea { anchors.fill: parent; onClicked: win.resetPageZoom() } }
        RoundIconButton { size: dp(36); iconSize: dp(15); iconPath: win.ico.plus; onClicked: win.stepPageZoom(0.1) }
      }
    }
  }

  Popup {
    id: settingsSheet
    property int activeTab: 0

    modal: true
    focus: true
    x: 0
    y: win.height - height
    width: win.width
    height: Math.min(win.height * 0.88, dp(680))
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#a805070c" }
    background: Rectangle { color: win.bgSurface; radius: dp(26); border.color: win.bgBorder; border.width: 1 }
    enter: Transition { NumberAnimation { property: "y"; from: win.height; to: win.height - settingsSheet.height; duration: 200; easing.type: Easing.OutCubic } }
    exit: Transition { NumberAnimation { property: "y"; to: win.height; duration: 150; easing.type: Easing.InCubic } }

    contentItem: ColumnLayout {
      spacing: 0
      Rectangle { Layout.alignment: Qt.AlignHCenter; Layout.topMargin: dp(10); Layout.bottomMargin: dp(8); width: dp(40); height: dp(4); radius: dp(2); color: "#3d465c" }
      RowLayout {
        Layout.fillWidth: true
        Layout.leftMargin: dp(18)
        Layout.rightMargin: dp(12)
        Layout.bottomMargin: dp(10)
        Text { text: "Настройки"; color: win.textPrimary; font.pixelSize: win.fontXL; font.weight: Font.DemiBold; Layout.fillWidth: true }
        RoundIconButton { size: dp(38); iconSize: dp(17); iconPath: win.ico.close; onClicked: settingsSheet.close() }
      }

      Rectangle {
        Layout.fillWidth: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(14)
        Layout.bottomMargin: dp(12)
        Layout.preferredHeight: dp(42)
        radius: dp(21)
        color: win.bgCard
        border.color: win.bgBorder
        Rectangle { height: parent.height - dp(6); width: (parent.width - dp(6)) / 3; y: dp(3); x: dp(3) + settingsSheet.activeTab * width; radius: height / 2; color: "#252d42"; Behavior on x { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } } }
        RowLayout {
          anchors.fill: parent
          spacing: 0
          Repeater {
            model: ["Экран", "Защита", "Данные"]
            delegate: Item {
              Layout.fillWidth: true
              Layout.fillHeight: true
              Text { anchors.centerIn: parent; text: modelData; color: settingsSheet.activeTab === index ? win.textPrimary : win.textSecondary; font.pixelSize: win.fontS; font.weight: settingsSheet.activeTab === index ? Font.DemiBold : Font.Normal }
              MouseArea { anchors.fill: parent; onClicked: settingsSheet.activeTab = index }
            }
          }
        }
      }

      ScrollView {
        id: settingsScroll
        Layout.fillWidth: true
        Layout.fillHeight: true
        clip: true
        ScrollBar.vertical.policy: ScrollBar.AsNeeded
        ColumnLayout {
          width: settingsScroll.availableWidth - dp(28)
          x: dp(14)
          spacing: dp(12)

          Rectangle {
            visible: settingsSheet.activeTab === 0
            Layout.fillWidth: true
            Layout.preferredHeight: appearanceCol.implicitHeight + dp(28)
            radius: dp(22)
            color: win.bgCard
            border.color: win.bgBorder
            ColumnLayout {
              id: appearanceCol
              anchors.fill: parent
              anchors.margins: dp(14)
              spacing: dp(10)
              Text { text: "Размер интерфейса"; color: win.textPrimary; font.pixelSize: win.fontM }
              Flow {
                Layout.fillWidth: true
                spacing: dp(6)
                Repeater {
                  model: [{ val: 0.0, label: "Авто" }, { val: 0.85, label: "85%" }, { val: 0.95, label: "95%" }, { val: 1.0, label: "100%" }, { val: 1.15, label: "115%" }, { val: 1.30, label: "130%" }]
                  delegate: Rectangle {
                    readonly property bool selected: Math.abs(appSettings.uiScale - modelData.val) < 0.01
                    height: dp(34)
                    width: Math.max(dp(52), scLbl.implicitWidth + dp(20))
                    radius: dp(17)
                    color: selected ? appSettings.accentColor : "#212737"
                    Text { id: scLbl; anchors.centerIn: parent; text: modelData.label; color: selected ? "#090b10" : win.textPrimary; font.pixelSize: win.fontS; font.weight: selected ? Font.DemiBold : Font.Normal }
                    MouseArea { anchors.fill: parent; onClicked: { appSettings.uiScale = modelData.val; win.syncSettingsNow() } }
                  }
                }
              }
              LumenSwitchRow { label: "Адаптивный масштаб сайтов"; checked: appSettings.autoWebZoom; onToggled: function(v) { appSettings.autoWebZoom = v; win.syncSettingsNow(); if (activeView()) activeView().zoomFactor = win.effectivePageZoom } }
              LumenSwitchRow { label: "Показывать приветствие"; checked: appSettings.showGreeting; onToggled: function(v) { appSettings.showGreeting = v; win.syncSettingsNow() } }
              LumenSwitchRow { label: "Плотные плитки"; checked: appSettings.denseTiles; onToggled: function(v) { appSettings.denseTiles = v; win.syncSettingsNow() } }
              LumenSwitchRow { label: "Всегда показывать панель"; hint: "Не скрывать нижнюю панель при прокрутке"; checked: appSettings.alwaysShowToolbar; onToggled: function(v) { appSettings.alwaysShowToolbar = v; win.syncSettingsNow() } }
              LumenSwitchRow { label: "Открывать из библиотеки в новой вкладке"; checked: appSettings.openInNewTab; onToggled: function(v) { appSettings.openInNewTab = v; win.syncSettingsNow() } }
              Text { text: "Блоки на старте"; color: win.textPrimary; font.pixelSize: win.fontM; Layout.topMargin: dp(4) }
              LumenSwitchRow { label: "Быстрый доступ"; checked: appSettings.showHomeShortcuts; onToggled: function(v) { appSettings.showHomeShortcuts = v; win.syncSettingsNow() } }
              LumenSwitchRow { label: "Закладки"; checked: appSettings.showHomeBookmarks; onToggled: function(v) { appSettings.showHomeBookmarks = v; win.syncSettingsNow() } }
              LumenSwitchRow { label: "Недавняя история"; checked: appSettings.showHomeHistory; onToggled: function(v) { appSettings.showHomeHistory = v; win.syncSettingsNow() } }
              Text { text: "Акцент"; color: win.textPrimary; font.pixelSize: win.fontM; Layout.topMargin: dp(4) }
              RowLayout {
                spacing: dp(12)
                Repeater {
                  model: ["#8fa8ff", "#5eead4", "#fb923c", "#f472b6", "#a78bfa", "#34d399", "#f87171", "#38bdf8"]
                  delegate: Rectangle {
                    width: dp(30)
                    height: dp(30)
                    radius: dp(15)
                    color: modelData
                    border.width: appSettings.accentColor === modelData ? 3 : 0
                    border.color: "#ffffff"
                    MouseArea { anchors.fill: parent; onClicked: { appSettings.accentColor = modelData; win.syncSettingsNow() } }
                  }
                }
              }
              LumenSwitchRow { label: "Скрывать полосы прокрутки"; checked: appSettings.hideScrollBars; onToggled: function(v) { appSettings.hideScrollBars = v; win.syncSettingsNow() } }
            }
          }

          ColumnLayout {
            visible: settingsSheet.activeTab === 1
            Layout.fillWidth: true
            spacing: dp(12)
            Rectangle {
              Layout.fillWidth: true
              Layout.preferredHeight: privacyCol.implicitHeight + dp(28)
              radius: dp(22)
              color: win.bgCard
              border.color: win.bgBorder
              ColumnLayout {
                id: privacyCol
                anchors.fill: parent
                anchors.margins: dp(14)
                spacing: dp(8)
                LumenSwitchRow { label: "Максимальный блокировщик"; hint: "РСЯ, AdFox, тизеры, кликандеры и реклама в плеерах"; checked: appSettings.blockTrackers; onToggled: function(v) { appSettings.blockTrackers = v; win.syncSettingsNow(); lumenBridge.adBlockEnabled = v; win.applyPagePreferences() } }
                LumenSwitchRow { label: "Сохранять пароли и автогенерация"; checked: appSettings.savePasswords; onToggled: function(v) { appSettings.savePasswords = v; win.syncSettingsNow() } }
                LumenSwitchRow { label: "Только HTTPS-соединения"; checked: appSettings.forceHttps; onToggled: function(v) { appSettings.forceHttps = v; win.syncSettingsNow() } }
                LumenSwitchRow { label: "Выполнять JavaScript"; checked: appSettings.jsEnabled; onToggled: function(v) { appSettings.jsEnabled = v; win.syncSettingsNow() } }
              }
            }
            Rectangle {
              visible: (appSettings.savedLogins || []).length > 0
              Layout.fillWidth: true
              Layout.preferredHeight: pwListCol.implicitHeight + dp(28)
              radius: dp(22)
              color: win.bgCard
              border.color: win.bgBorder
              ColumnLayout {
                id: pwListCol
                anchors.fill: parent
                anchors.margins: dp(14)
                spacing: dp(8)
                Text { text: "СОХРАНЁННЫЕ ВХОДЫ (" + (appSettings.savedLogins || []).length + ")"; color: win.textMuted; font.pixelSize: win.fontXS; font.letterSpacing: 1.1 }
                Repeater {
                  model: appSettings.savedLogins || []
                  delegate: RowLayout {
                    Layout.fillWidth: true
                    spacing: dp(8)
                    VectorIcon { paths: win.ico.key; iconColor: appSettings.accentColor; size: dp(14) }
                    ColumnLayout { Layout.fillWidth: true; spacing: 0; Text { text: modelData.host; color: win.textPrimary; font.pixelSize: win.fontS; font.weight: Font.Medium } Text { text: modelData.username || "аккаунт"; color: win.textMuted; font.pixelSize: win.fontXS } }
                    RoundIconButton { size: dp(32); iconSize: dp(14); iconPath: win.ico.copy; iconColor: win.textSecondary; onClicked: { win.copyToClipboard(modelData.password); win.showToast("Пароль скопирован") } }
                    RoundIconButton { size: dp(32); iconSize: dp(14); iconPath: win.ico.close; iconColor: win.dangerColor; onClicked: win.removeSavedLogin(modelData.host, modelData.username) }
                  }
                }
              }
            }
          }

          ColumnLayout {
            visible: settingsSheet.activeTab === 2
            Layout.fillWidth: true
            spacing: dp(12)
            Rectangle {
              Layout.fillWidth: true
              Layout.preferredHeight: filesCol.implicitHeight + dp(28)
              radius: dp(22)
              color: win.bgCard
              border.color: win.bgBorder
              ColumnLayout {
                id: filesCol
                anchors.fill: parent
                anchors.margins: dp(14)
                spacing: dp(8)
                LumenSwitchRow { label: "Умная сортировка по папкам"; hint: "Музыка → Музыка, фото → Картинки, PDF/DOC → Документы, остальное → Загрузки"; checked: appSettings.sortFolders; onToggled: function(v) { appSettings.sortFolders = v; win.syncSettingsNow() } }
                LumenSwitchRow { label: "Экономия ОЗУ (для слабых устройств)"; hint: "Замораживает фоновые вкладки и выгружает лишние сверх 3 открытых"; checked: appSettings.memorySaver; onToggled: function(v) { appSettings.memorySaver = v; win.syncSettingsNow(); win.evictExcessBackgroundTabs() } }
                LumenSwitchRow { label: "Восстанавливать вкладки при запуске"; checked: appSettings.restoreSession; onToggled: function(v) { appSettings.restoreSession = v; win.syncSettingsNow() } }
                LumenSwitchRow { label: "Очищать данные при выходе"; hint: "История, cookies и кэш при закрытии приложения"; checked: appSettings.clearDataOnExit; onToggled: function(v) { appSettings.clearDataOnExit = v; win.syncSettingsNow() } }
              }
            }
            Text { text: "Очистка"; color: win.textMuted; font.pixelSize: win.fontXS; font.letterSpacing: 1.0; Layout.topMargin: dp(4) }
            RowLayout {
              Layout.fillWidth: true
              spacing: dp(8)
              PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "Кэш"; bd: win.bgBorder; onClicked: { mainProfile.clearHttpCache(); privateProfile.clearHttpCache(); win.showToast("Кэш очищен") } }
              PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "История"; bg: "#24161a"; fg: win.dangerColor; bd: "#4a282e"; onClicked: { appSettings.history = []; win.syncSettingsNow(); win.showToast("История очищена") } }
            }
            RowLayout {
              Layout.fillWidth: true
              spacing: dp(8)
              PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "Cookies"; bd: win.bgBorder; onClicked: { try { mainProfile.cookieStore.deleteAllCookies() } catch(e) {} win.showToast("Cookies очищены") } }
              PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "Пароли"; bg: "#24161a"; fg: win.dangerColor; bd: "#4a282e"; onClicked: { appSettings.savedLogins = []; win.syncSettingsNow(); win.showToast("Пароли удалены") } }
            }
            PillBtn { Layout.fillWidth: true; implicitHeight: dp(46); text: "Очистить всё (история, кэш, cookies, пароли)"; bg: "#24161a"; fg: win.dangerColor; bd: "#4a282e"; onClicked: {
                appSettings.history = []; appSettings.savedLogins = []; win.syncSettingsNow();
                mainProfile.clearHttpCache(); privateProfile.clearHttpCache();
                try { mainProfile.cookieStore.deleteAllCookies() } catch(e) {}
                win.showToast("Все данные очищены")
              } }
            Text {
              text: "Ярлыков: " + ((appSettings.customSites || []).length) + "  ·  Закладок: " + ((appSettings.bookmarks || []).length) + "  ·  Загружено в ОЗУ: " + win.loadedTabCount()
              color: win.textMuted
              font.pixelSize: win.fontXS
              Layout.fillWidth: true
              wrapMode: Text.WordWrap
            }
          }

          Item { Layout.preferredHeight: dp(16) }
        }
      }
    }
  }

  Popup {
    id: shortcutActionSheet
    modal: true
    focus: true
    x: 0
    y: win.height - height
    width: win.width
    height: Math.min(win.height * 0.58, shortcutSheetCol.implicitHeight + dp(36))
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    dim: true
    Overlay.modal: Rectangle { color: "#a805070c" }
    background: Rectangle {
      color: win.bgSurface
      radius: dp(26)
      border.color: win.bgBorder
      border.width: 1
    }
    enter: Transition {
      NumberAnimation { property: "y"; from: win.height; to: win.height - shortcutActionSheet.height; duration: 200; easing.type: Easing.OutCubic }
    }
    exit: Transition {
      NumberAnimation { property: "y"; to: win.height; duration: 150; easing.type: Easing.InCubic }
    }
    readonly property bool isCustom: !!(win.shortcutMenuTarget && !win.shortcutMenuTarget.builtin)
    contentItem: ColumnLayout {
      id: shortcutSheetCol
      spacing: 0
      Rectangle {
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: dp(10)
        Layout.bottomMargin: dp(8)
        width: dp(40)
        height: dp(4)
        radius: dp(2)
        color: "#3d465c"
      }
      RowLayout {
        Layout.fillWidth: true
        Layout.leftMargin: dp(18)
        Layout.rightMargin: dp(12)
        Layout.bottomMargin: dp(12)
        spacing: dp(10)
        SiteFavicon {
          boxSize: dp(42)
          boxRadius: dp(21)
          iconSize: dp(22)
          pageUrl: win.shortcutMenuTarget ? win.shortcutMenuTarget.url : ""
          iconUrl: win.shortcutMenuTarget ? (win.shortcutMenuTarget.iconUrl || "") : ""
          fallbackText: win.shortcutMenuTarget ? win.shortcutMenuTarget.name : ""
          tintColor: win.shortcutMenuTarget ? win.shortcutMenuTarget.tint : appSettings.accentColor
        }
        ColumnLayout {
          Layout.fillWidth: true
          spacing: dp(2)
          Text {
            text: win.shortcutMenuTarget ? win.shortcutMenuTarget.name : ""
            color: win.textPrimary
            font.pixelSize: win.fontL
            font.weight: Font.DemiBold
            elide: Text.ElideRight
            Layout.fillWidth: true
          }
          Text {
            text: win.shortcutMenuTarget ? win.displayUrl(win.shortcutMenuTarget.url) : ""
            color: win.textMuted
            font.pixelSize: win.fontXS
            elide: Text.ElideMiddle
            Layout.fillWidth: true
          }
        }
        RoundIconButton {
          size: dp(36)
          iconSize: dp(16)
          iconPath: win.ico.close
          onClicked: shortcutActionSheet.close()
        }
      }
      Rectangle { Layout.fillWidth: true; height: 1; color: win.bgBorder; Layout.leftMargin: dp(16); Layout.rightMargin: dp(16); Layout.bottomMargin: dp(8) }

      ColumnLayout {
        Layout.fillWidth: true
        Layout.leftMargin: dp(14)
        Layout.rightMargin: dp(14)
        Layout.bottomMargin: dp(18)
        spacing: dp(8)

        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: dp(48)
          radius: dp(16)
          color: saOpen.pressed ? win.bgCardHover : win.bgCard
          border.color: win.bgBorder
          Text { anchors.left: parent.left; anchors.leftMargin: dp(16); anchors.verticalCenter: parent.verticalCenter; text: "Открыть"; color: win.textPrimary; font.pixelSize: win.fontM }
          MouseArea { id: saOpen; anchors.fill: parent; onClicked: { if (win.shortcutMenuTarget) win.navigate(win.shortcutMenuTarget.url); shortcutActionSheet.close() } }
        }
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: dp(48)
          radius: dp(16)
          color: saNew.pressed ? win.bgCardHover : win.bgCard
          border.color: win.bgBorder
          Text { anchors.left: parent.left; anchors.leftMargin: dp(16); anchors.verticalCenter: parent.verticalCenter; text: "Открыть в новой вкладке"; color: win.textPrimary; font.pixelSize: win.fontM }
          MouseArea { id: saNew; anchors.fill: parent; onClicked: { if (win.shortcutMenuTarget) win.newTab(win.shortcutMenuTarget.url, false, false); shortcutActionSheet.close() } }
        }
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: dp(48)
          radius: dp(16)
          color: saPriv.pressed ? "#2a1f3d" : win.privateCard
          border.color: "#3d2a55"
          Text { anchors.left: parent.left; anchors.leftMargin: dp(16); anchors.verticalCenter: parent.verticalCenter; text: "Приватная вкладка"; color: "#e9d5ff"; font.pixelSize: win.fontM }
          MouseArea { id: saPriv; anchors.fill: parent; onClicked: { if (win.shortcutMenuTarget) win.newTab(win.shortcutMenuTarget.url, true, false); shortcutActionSheet.close() } }
        }
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: dp(48)
          radius: dp(16)
          color: saCopy.pressed ? win.bgCardHover : win.bgCard
          border.color: win.bgBorder
          Text { anchors.left: parent.left; anchors.leftMargin: dp(16); anchors.verticalCenter: parent.verticalCenter; text: "Копировать ссылку"; color: win.textPrimary; font.pixelSize: win.fontM }
          MouseArea { id: saCopy; anchors.fill: parent; onClicked: {
              if (win.shortcutMenuTarget) {
                win.copyToClipboard(win.shortcutMenuTarget.url)
                win.showToast("Ссылка скопирована")
              }
              shortcutActionSheet.close()
            } }
        }
        Rectangle {
          visible: shortcutActionSheet.isCustom
          Layout.fillWidth: true
          Layout.preferredHeight: dp(48)
          radius: dp(16)
          color: saEdit.pressed ? win.bgCardHover : win.bgCard
          border.color: win.bgBorder
          Text { anchors.left: parent.left; anchors.leftMargin: dp(16); anchors.verticalCenter: parent.verticalCenter; text: "Изменить ярлык"; color: win.textPrimary; font.pixelSize: win.fontM }
          MouseArea { id: saEdit; anchors.fill: parent; onClicked: { var t = win.shortcutMenuTarget; shortcutActionSheet.close(); if (t) win.openAddSiteDialog(t.name, t.url, t.url, t.iconUrl || "") } }
        }
        Rectangle {
          visible: shortcutActionSheet.isCustom
          Layout.fillWidth: true
          Layout.preferredHeight: dp(48)
          radius: dp(16)
          color: saDel.pressed ? "#3a1c20" : "#24161a"
          border.color: "#4a282e"
          Text { anchors.left: parent.left; anchors.leftMargin: dp(16); anchors.verticalCenter: parent.verticalCenter; text: "Удалить ярлык"; color: win.dangerColor; font.pixelSize: win.fontM }
          MouseArea { id: saDel; anchors.fill: parent; onClicked: { if (win.shortcutMenuTarget) { win.removeCustomSiteByUrl(win.shortcutMenuTarget.url); win.showToast("Ярлык удалён") } shortcutActionSheet.close() } }
        }
      }
    }
  }

  Popup {
    id: contextSheet
    modal: true
    focus: true
    x: dp(16)
    y: (win.height - height) / 2
    width: win.width - dp(32)
    padding: dp(16)
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    Overlay.modal: Rectangle { color: "#a005070c" }
    background: Rectangle { color: win.bgSurface; radius: dp(24); border.color: win.bgBorder }
    contentItem: ColumnLayout {
      spacing: dp(8)
      Text { visible: win.contextLinkUrl.length > 0 || win.contextMediaUrl.length > 0; text: win.contextLinkUrl || win.contextMediaUrl; color: win.textMuted; font.pixelSize: win.fontXS; elide: Text.ElideMiddle; Layout.fillWidth: true }
      PillBtn { visible: win.contextMediaUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; bg: "#1c263b"; bd: appSettings.accentColor; bold: true; text: win.contextIsImage ? "Скачать картинку" : "Скачать медиа"; onClicked: { if (activeView()) activeView().triggerWebAction(win.contextIsImage ? WebEngineView.DownloadImageToDisk : WebEngineView.DownloadMediaToDisk); contextSheet.close() } }
      PillBtn { visible: win.contextIsImage && win.contextMediaUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; text: "Открыть картинку в новой вкладке"; onClicked: { win.newTab(win.contextMediaUrl, win.currentTab().isPrivate, false); contextSheet.close() } }
      PillBtn { visible: win.contextLinkUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; text: "Открыть в новой вкладке"; onClicked: { win.newTab(win.contextLinkUrl, win.currentTab().isPrivate, false); contextSheet.close() } }
      PillBtn { visible: win.contextLinkUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; text: "Открыть в фоновой вкладке"; onClicked: { win.newTab(win.contextLinkUrl, win.currentTab().isPrivate, true); win.showToast("Открыто в фоне"); contextSheet.close() } }
      PillBtn { visible: win.contextLinkUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; bg: win.privateCard; fg: "#e9d5ff"; text: "Открыть в приватной вкладке"; onClicked: { win.newTab(win.contextLinkUrl, true, false); contextSheet.close() } }
      PillBtn { visible: win.contextLinkUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; text: "Скачать по ссылке"; onClicked: { if (activeView()) activeView().triggerWebAction(WebEngineView.DownloadLinkToDisk); contextSheet.close() } }
      PillBtn { visible: win.contextLinkUrl.length > 0 || win.contextMediaUrl.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; text: win.contextLinkUrl.length > 0 ? "Копировать ссылку" : "Копировать адрес медиа"; onClicked: { win.copyToClipboard(win.cleanTrackingParams(win.contextLinkUrl || win.contextMediaUrl)); win.showToast("Скопировано"); contextSheet.close() } }
      PillBtn { visible: win.contextSelectedText.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; text: "Копировать текст"; onClicked: { win.copyToClipboard(win.contextSelectedText); win.showToast("Текст скопирован"); contextSheet.close() } }
      PillBtn { visible: win.contextSelectedText.length > 0; Layout.fillWidth: true; align: Text.AlignLeft; fg: appSettings.accentColor; text: "Найти «" + win.contextSelectedText.substring(0, 22) + "»"; onClicked: { win.newTab(win.searchUrl(win.contextSelectedText), win.currentTab().isPrivate, false); contextSheet.close() } }
    }
  }

  Popup {
    id: addSiteDialog
    modal: true
    focus: true
    x: (win.width - width) / 2
    y: (win.height - height) / 2
    width: Math.min(win.width - dp(32), dp(360))
    padding: dp(18)
    Overlay.modal: Rectangle { color: "#a005070c" }
    background: Rectangle { radius: dp(24); color: win.bgSurface; border.color: win.bgBorder }
    contentItem: ColumnLayout {
      spacing: dp(12)
      Text { text: win.editingOriginalUrl.length > 0 ? "Изменить ярлык" : "Новый ярлык"; color: win.textPrimary; font.pixelSize: win.fontL; font.weight: Font.DemiBold }
      TextField {
        id: siteNameField
        Layout.fillWidth: true
        Layout.preferredHeight: dp(44)
        placeholderText: "Название"
        color: win.textPrimary
        placeholderTextColor: win.textMuted
        font.pixelSize: win.fontM
        leftPadding: dp(14)
        rightPadding: dp(14)
        background: Rectangle { radius: dp(16); color: win.bgCard; border.color: siteNameField.activeFocus ? appSettings.accentColor : win.bgBorder }
      }
      TextField {
        id: siteUrlField
        Layout.fillWidth: true
        Layout.preferredHeight: dp(44)
        placeholderText: "https://example.com"
        color: win.textPrimary
        placeholderTextColor: win.textMuted
        font.pixelSize: win.fontM
        leftPadding: dp(14)
        rightPadding: dp(14)
        background: Rectangle { radius: dp(16); color: win.bgCard; border.color: siteUrlField.activeFocus ? appSettings.accentColor : win.bgBorder }
      }
      RowLayout {
        Layout.fillWidth: true
        spacing: dp(8)
        PillBtn { Layout.fillWidth: true; text: "Отмена"; fg: win.textSecondary; onClicked: { win.editingOriginalUrl = ""; addSiteDialog.close() } }
        PillBtn { Layout.fillWidth: true; text: "Сохранить"; bg: appSettings.accentColor; fg: "#090b10"; bold: true; onClicked: { if (win.saveCustomSite(siteNameField.text, siteUrlField.text, win.pendingSiteIconUrl)) win.showToast("Ярлык сохранён"); else win.showToast("Не удалось сохранить"); addSiteDialog.close() } }
      }
    }
  }

  Popup {
    id: jsDialogPopup
    modal: true
    focus: true
    x: (win.width - width) / 2
    y: (win.height - height) / 2
    width: Math.min(win.width - dp(32), dp(360))
    padding: dp(18)
    closePolicy: Popup.NoAutoClose
    Overlay.modal: Rectangle { color: "#a005070c" }
    background: Rectangle { radius: dp(24); color: win.bgSurface; border.color: win.bgBorder }
    contentItem: ColumnLayout {
      spacing: dp(12)
      Text { id: jsDialogMessage; Layout.fillWidth: true; color: win.textPrimary; font.pixelSize: win.fontM; wrapMode: Text.WordWrap }
      TextField { id: jsPromptInput; Layout.fillWidth: true; Layout.preferredHeight: dp(42); color: win.textPrimary; font.pixelSize: win.fontM; leftPadding: dp(14); rightPadding: dp(14); background: Rectangle { radius: dp(16); color: win.bgCard; border.color: appSettings.accentColor } }
      RowLayout {
        Layout.fillWidth: true
        spacing: dp(8)
        PillBtn { id: jsCancelBtn; Layout.fillWidth: true; text: "Отмена"; fg: win.textSecondary; onClicked: { if (win.pendingJsDialog) win.pendingJsDialog.dialogReject(); win.pendingJsDialog = null; jsDialogPopup.close() } }
        PillBtn { Layout.fillWidth: true; text: "OK"; bg: appSettings.accentColor; fg: "#090b10"; bold: true; onClicked: { if (win.pendingJsDialog) { if (jsPromptInput.visible) win.pendingJsDialog.dialogAccept(jsPromptInput.text); else win.pendingJsDialog.dialogAccept() } win.pendingJsDialog = null; jsDialogPopup.close() } }
      }
    }
  }

  Popup {
    id: certErrorPopup
    modal: true
    focus: true
    x: (win.width - width) / 2
    y: (win.height - height) / 2
    width: Math.min(win.width - dp(32), dp(360))
    padding: dp(18)
    closePolicy: Popup.NoAutoClose
    Overlay.modal: Rectangle { color: "#a005070c" }
    background: Rectangle { radius: dp(24); color: "#1d1418"; border.color: "#6b3038" }
    contentItem: ColumnLayout {
      spacing: dp(12)
      Text { text: "Проблема с сертификатом"; color: win.dangerColor; font.pixelSize: win.fontL; font.weight: Font.DemiBold }
      Text { id: certErrorText; Layout.fillWidth: true; color: win.textPrimary; font.pixelSize: win.fontS; wrapMode: Text.WordWrap }
      RowLayout {
        Layout.fillWidth: true
        spacing: dp(8)
        PillBtn { Layout.fillWidth: true; text: "Назад"; bg: appSettings.accentColor; fg: "#090b10"; bold: true; onClicked: { if (win.pendingCertError) win.pendingCertError.rejectCertificate(); win.pendingCertError = null; certErrorPopup.close() } }
        PillBtn { Layout.fillWidth: true; text: "Продолжить"; bg: "#342024"; fg: win.dangerColor; onClicked: { if (win.pendingCertError) win.pendingCertError.acceptCertificate(); win.pendingCertError = null; certErrorPopup.close() } }
      }
    }
  }

  Popup {
    id: permPopup
    modal: true
    focus: true
    x: (win.width - width) / 2
    y: (win.height - height) / 2
    width: Math.min(win.width - dp(32), dp(360))
    padding: dp(18)
    closePolicy: Popup.NoAutoClose
    Overlay.modal: Rectangle { color: "#a005070c" }
    background: Rectangle { radius: dp(24); color: win.bgSurface; border.color: win.bgBorder }
    contentItem: ColumnLayout {
      spacing: dp(12)
      Text { text: "Запрос разрешения"; color: win.textPrimary; font.pixelSize: win.fontL; font.weight: Font.DemiBold }
      Text { id: permText; Layout.fillWidth: true; color: win.textSecondary; font.pixelSize: win.fontS; wrapMode: Text.WordWrap }
      RowLayout {
        Layout.fillWidth: true
        spacing: dp(8)
        PillBtn { Layout.fillWidth: true; text: "Запретить"; fg: win.textSecondary; onClicked: { if (win.pendingPermView) win.pendingPermView.grantFeaturePermission(win.pendingPermOrigin, win.pendingPermFeature, false); permPopup.close() } }
        PillBtn { Layout.fillWidth: true; text: "Разрешить"; bg: appSettings.accentColor; fg: "#090b10"; bold: true; onClicked: { if (win.pendingPermView) win.pendingPermView.grantFeaturePermission(win.pendingPermOrigin, win.pendingPermFeature, true); permPopup.close() } }
      }
    }
  }

  Rectangle {
    id: toast
    property bool showUndo: false
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: (win.toolbarHidden && !win.showingHome ? dp(18) : win.barHeight + dp(14))
    width: Math.min(toastRow.implicitWidth + dp(32), win.width - dp(32))
    height: dp(42)
    radius: dp(21)
    color: "#1c2232"
    border.color: "#2e374d"
    opacity: 0
    scale: opacity > 0 ? 1.0 : 0.92
    z: 100
    visible: opacity > 0
    Behavior on opacity { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
    Behavior on scale { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
    RowLayout {
      id: toastRow
      anchors.centerIn: parent
      spacing: dp(12)
      Text { id: toastLabel; color: win.textPrimary; font.pixelSize: win.fontS }
      Text {
        visible: toast.showUndo && win.closedTabsHistory.length > 0
        text: "ОТМЕНИТЬ"
        color: appSettings.accentColor
        font.pixelSize: win.fontS
        font.weight: Font.Bold
        MouseArea { anchors.fill: parent; anchors.margins: -dp(6); onClicked: { toast.opacity = 0; win.restoreClosedTab(0) } }
      }
    }
    function show(msg, withUndo) { toastLabel.text = msg; toast.showUndo = withUndo === true; toast.opacity = 1; toastTimer.restart() }
    Timer { id: toastTimer; interval: 2500; onTriggered: toast.opacity = 0 }
  }

  TapHandler {
    gesturePolicy: TapHandler.ReleaseWithinBounds
    onTapped: function(point) { if (Qt.inputMethod.visible && !win.addressEditMode && !win.findBarVisible) win.dismissPageKeyboard() }
  }

  Connections {
    target: Qt.application
    function onStateChanged() {
      if (Qt.application.state !== Qt.ApplicationActive) {
        if (!appSettings.clearDataOnExit) {
          if (!win.showingHome) win.captureTabPreview(win.activeTabIndex)
          win.saveSession()
        }
        win.syncSettingsNow()
      }
    }
  }

  Shortcut { sequence: "Ctrl+L"; onActivated: win.openAddressEditor() }
  Shortcut { sequence: "Ctrl+R"; onActivated: if (!showingHome && activeView()) activeView().reload() }
  Shortcut { sequence: "Ctrl+T"; onActivated: win.newTab("about:blank", false, false) }
  Shortcut { sequence: "Ctrl+Shift+P"; onActivated: win.newTab("about:blank", true, false) }
  Shortcut { sequence: "Ctrl+W"; onActivated: win.closeTab(activeTabIndex) }
  Shortcut { sequence: "Ctrl+F"; onActivated: if (!showingHome) win.openFindBar() }
  Shortcut { sequence: "Ctrl+D"; onActivated: win.toggleCurrentBookmark() }
  Shortcut { sequence: "Alt+Left"; onActivated: if (!showingHome && activeView()) activeView().goBack() }
  Shortcut { sequence: "Alt+Right"; onActivated: if (!showingHome && activeView()) activeView().goForward() }
  Shortcut {
    sequence: "Escape"
    onActivated: {
      if (qrScannerPopup.opened) qrScannerPopup.close()
      else if (win.addressEditMode) win.closeAddressEditor()
      else if (win.isFullscreen) { win.isFullscreen = false; win.showNormal(); if (activeView()) activeView().triggerWebAction(WebEngineView.ExitFullScreen) }
      else if (findBarVisible) win.closeFindBar()
      else if (Qt.inputMethod.visible) win.hideKeyboard()
      else if (activeView()) activeView().forceActiveFocus()
    }
  }

  Component.onCompleted: {
    lumenBridge.adBlockEnabled = appSettings.blockTrackers
    lumenBridge.attachInterceptor(mainProfile)
    lumenBridge.attachInterceptor(privateProfile)
    installStealthScripts(mainProfile)
    installStealthScripts(privateProfile)
    restoreSession()
  }

  onClosing: {
    if (appSettings.clearDataOnExit) {
      appSettings.history = []
      appSettings.lastSession = "[]"
      lumenBridge.pruneUnusedPreviews([])
      mainProfile.clearHttpCache()
      privateProfile.clearHttpCache()
      try { mainProfile.cookieStore.deleteAllCookies() } catch (e) {}
    } else {
      saveSession()
    }
    syncSettingsNow()
  }
}