Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DF2606A329
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 06:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=x291T78P;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JW19dvaj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FAAD605F5;
	Mon, 30 Nov 2026 06:33:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zc_0lsvVYBJC; Mon, 30 Nov 2026 06:33:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C49D605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796020397;
	b=MnGPFp//Fazp4coFVrKOqBcLMYCtz6kXe2d9c8rGRh6ubFJeMyG2dV3xC+Pd0gtdyEH+
	 OcA8uzSizXu7ACZkNcseAjHStGprHtvRVMULXt7XBhXCboC4/0jA+QCSXeUnhhErT0cIh
	 1xTsueK4jM0j3vQbZpLDRs1m9P99D9Ppi/vuNI6FZ+1/pqwkAM2pEGIymLoIw//6MwQe+
	 Q5qPdwA1xFVnHvuZWnKb4nx4KmNUcKSYpMB+b70iHsWbvFUCzNhyTpZqByrqHZgCfN8rX
	 HkZUAy1gkj+yIdumdCq26+366mr/DGR/JfdFDX+kpgYGvLMvFtAKbTw1ddkmowWkcOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=shsxDLLrs9S+ZC/EYnrAaNM2Pn1BJ9F7YtMLRy+GCAc=;
	b=gcOxD8tfrjA+hNVcRvAmwyPjfHrmYb58WNea2zLk1R2EMgNJt7m5CoahOf0j1lPnmeX0
	 QXDlGNz9HnHglZdr+2Vn+y8kiEAMbFW6wO9DjRYae8DrbkgbP2FiFN7osQoJ1W61ZRMx9
	 EX5Oc0wynfydfWq1y3G8CoMzil3NTL4oSCpCgL/o/TISyQ2ju9cy/skzfnSVtgwsaa2VV
	 JPE5oWZAhrIG4Gjf0rs4qUgofRJBtguTwyFO34FKwnTRjIsJdQAw3ectmb1+vIWIdQZH9
	 i104iXq8GA0aX+sOVkOWnl5oMSy3vz9ZrMCdsZyyTi819yvINfUdOVhNF/i72nTmbaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796020397;
	bh=shsxDLLrs9S+ZC/EYnrAaNM2Pn1BJ9F7YtMLRy+GCAc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x291T78P+2v2Tz2HLjwBi3HpvLudHN+XM3fX02c2AXOepTYVlt+tdm6A1bVFhr2yx
	 77P49SKFXQoyWwsuugK2JWUjprtX32vQKvc1zwaG/ma0nxxpIgqhLGUvMTUx1aYeGq
	 /6OEgnAa+vb7INwuy82HvbcZu6jjkYRRuYrMSyNHgktsMjsozABbSTS+mpdUTDNBEz
	 KTDmQzwHRgXf4B7Cn3NVYnljaL8129VwUEu4FkKUzno7qduknQRo0O5hFxEbsnwq8b
	 mRnHH6ozg4rBBAhVywvllxANvcMs/0llew2hRCVAa3/JMf0BdizWFle7HUOnGSlFx+
	 Ej25Ea+TZ6zWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C49D605F9;
	Mon, 30 Nov 2026 06:33:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 41A2949D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 06:33:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1D62940577
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 06:33:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HjlMhNTNsbqC for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 06:33:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6E034056B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=yifan2.li@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=JW19dvaj
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B6E034056B
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 06:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796020395; x=1827556395;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:mime-version;
 bh=shsxDLLrs9S+ZC/EYnrAaNM2Pn1BJ9F7YtMLRy+GCAc=;
 b=JW19dvajrb9GL4Niq+u+peuq5IQTFmWcto7MoZrGKH/06eY6tKsDGauV
 EgL8sOgP9UOa/y8sAmi2+pB1wTAGe7nGJUz44KYbJzKovD7Y6ZAQId2r/
 /SlBDzfDcRT52onXaWg+0nNHQJBnFGi4nD57H73kI4Hv7L73wO308SPgM
 QFSPprAUdR6WFeAn53JHsD5YZE+3pb1CChVWYGpJaZj9vSfCFtIHlJ6D8
 JadOeOEEEc/IaDWj9cQkrEUMgIt94RaE7+A6kaD1OG7Ys0Bi2+nCrEe1g
 d4PC4aRwfZhUu6M5lTW3ytYQHI6QMA4OMmqw0FN69gDG240MaG7I8MRZG g==;
X-CSE-ConnectionGUID: kXj8dbclSiaxFHmgjaL/bg==
X-CSE-MsgGUID: xLGCWIEDTvSGMdnv4BRZWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4743227"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208,217";a="4743227"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 22:33:13 -0800
X-CSE-ConnectionGUID: RFRwIs9ATuieAVzCXlgkwg==
X-CSE-MsgGUID: RsSAN+pQTe+u2/geOg4HfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208,217";a="13173005"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 22:33:13 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 22:33:12 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 22:33:12 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.11) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 22:33:12 -0800
Received: from MN7PR11MB170846.namprd11.prod.outlook.com
 (2603:10b6:208:5f0::20) by SN7PR11MB8109.namprd11.prod.outlook.com
 (2603:10b6:806:2e0::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:33:09 +0000
Received: from MN7PR11MB170846.namprd11.prod.outlook.com
 ([fe80::c6bd:5893:4010:b667]) by MN7PR11MB170846.namprd11.prod.outlook.com
 ([fe80::c6bd:5893:4010:b667%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 06:33:09 +0000
From: "Li, Yifan2" <yifan2.li@intel.com>
To: =?iso-8859-2?Q?=A3ukasz_G=B3adysz?= <info@gladysz.info>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>
Subject: Re: [PATCH iwl-net v2] igc: Disable PTM after the last device reset
 on remove
Thread-Topic: [PATCH iwl-net v2] igc: Disable PTM after the last device reset
 on remove
Thread-Index: AQHdf9p+5zZ9xhz6DUaW7EB1TAqNJrdGISaM
Date: Mon, 30 Nov 2026 06:33:09 +0000
Message-ID: <DSVPR11MB78121852F1314F97F2D681687FAF4E2@DSVPR11MB781218.namprd11.prod.outlook.com>
References: <CAHZ=e73Jg_vKe32gBqpcLm5mLGX6X1rMKscLURbfMwXrHNSCZA@mail.gmail.com>
In-Reply-To: <CAHZ=e73Jg_vKe32gBqpcLm5mLGX6X1rMKscLURbfMwXrHNSCZA@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN7PR11MB170846:EE_|SN7PR11MB8109:EE_
x-ms-office365-filtering-correlation-id: 28f1b9cb-0133-468d-7488-08df4eabcd1b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|13003099007|8096899003;
x-microsoft-antispam-message-info: FV1V591HpQupmWHJCpy6xQ/xt9LVfYzqiy+6RcUlO2/tg6/aDNgDGUWcKVF9+8TGD8VFOTQeo1T/AHzAG2LGmxJVd0Wf2r3JykEvoH7DOmJ0LdVgv1FROzasRYgYUj5KQ39R9RwiAwEE5newoK7f6klk5uWhJpjoutEPLDDrgCfda9xEj5uJWzmMo/J233qulDox/4trjBYRh1RPhy6MSKoNycDYJQEGfyus7y9H2H1WlSHa/LrW6JwHL0JmvOP8X0yAJNZUqSAkH3jihGEhq0srwEpZihGDvBlXaY6fG6AbS9I9FW7yENLZb2Y4fhYIeLdH9sd+zLSZPQbH1cUKgvbL4KCMySMmLR4+15jIx0mV/dtL6N7OKEJM4Kh9wt75PNOIaST98QrGO8mIwMBtF6fxpDaOtfFB8l9KhdpSOEVx51zzjUinlb1jjzcFNJTVhr21+15GSqEd60vNLgnWHYQelyG3slxfGErTGQkdIxlwma6evb2LkYG+ka1u04CPK+xb5iTorhoY00wYMsdXSPxgRkTCkAlgwygBhCjBUVbs2llD0jIhje7tVuwpF/yKdbInWhFnxtjHq9ubqLtHBVECYQH1nahvyUpsjDXmhI4qo9yRohuU7X8bYGOpKINAz9SAacO74AR6cCyLslImmkNNGpzdd8Uwenw77JT1G95SjBgNVq3+z5ucxIv/Tpbb
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN7PR11MB170846.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-2?Q?9T2TZ1FGxRsHIpdUElrzQnakrs2a477jaaM9TkkP6DcDH+ba5P9J/Xnukm?=
 =?iso-8859-2?Q?8m3MGNxILq2Yv1gyE5DCt5KwRcUCRAJDtc268lu8Ku/yOH4miRSv39BRXy?=
 =?iso-8859-2?Q?fvqVg6sItWAHT7FGrKzxHYHetMRBJXLL5eG/1qHQMxHCLz/ivjYgvnFu5p?=
 =?iso-8859-2?Q?YKmLrUSxpxWCHtUpTxdc13WMXYgtGjFdyqyYK92FX7pFNxJjlvGIMN/3Pl?=
 =?iso-8859-2?Q?/UPOgZ2AAmR9jfIpHjVHwZxujBZAnt5edG+1E6lriO2zF1ZUErU/t0aTE3?=
 =?iso-8859-2?Q?FqFjTVUdAl8KAh7W9CFPPiZZb5LRqEPhXqCEzNQYLNccTAq7FV3DIwjE8Z?=
 =?iso-8859-2?Q?kOyDUfQEUGiz3wi9KXYnMUZVBcen6CuSyoIAXG6XeXmTQxKcQ1dm+pW1lX?=
 =?iso-8859-2?Q?BE9H9UIjFAEHxmZTTKqDruLSfgNcYYoz9u3Rr2GLKRfTho2qJzUjONBQJH?=
 =?iso-8859-2?Q?9GTzlxGz3S3S1DoWVwzRaC5iLW/V17pc1UdNcjNttPGeh/bypzRuPXAFbb?=
 =?iso-8859-2?Q?ji8zeqSZDCpi5wh1Ez/oid5eNf0D+N+qGEuMCZZZNxvRkJi6+CCX2gObMo?=
 =?iso-8859-2?Q?2OUkdzp4+EEIoDzkPZgcju1ALfFsW5Z8YwXIZv7ItFCpfdkme3OiSSACQG?=
 =?iso-8859-2?Q?Zg8sejzgxSPTaZQpTC/pP6v9sq8tAaQRRUFm4xAwxYo+oe6oEvX0aD9evA?=
 =?iso-8859-2?Q?7Wtu1ifxFqHPfs5TBytb8pET2RULZowochbTkDNX6d7B673uZZyYwDLePR?=
 =?iso-8859-2?Q?0VQaqnm0RouNmR4fwHPWNbcRG29DBTRJf2sJwFOIk5uJqH91GKfLESL0Oy?=
 =?iso-8859-2?Q?BK8ENPcHByZHuHeFSjzR1Pbiv4AskLtRY3dCG0N2pr5gmCtcRrJKimz1Eo?=
 =?iso-8859-2?Q?rieoOetSzf6bC7wxPzvj9Wd9nFmsoyD9zgA8KYPcislKbHn1VeRAsxZK0F?=
 =?iso-8859-2?Q?7QMirqSlQcoMox7m3hWSpW2w+WLi/yHNRJIIX+3hvJMxHh9jk8MaYCkJ4u?=
 =?iso-8859-2?Q?+Nt9No3lJGPn2TrLOZ17HarQwI52/Pk4EDZY3HzryHE38w9hxC2x3FF5xx?=
 =?iso-8859-2?Q?w8FPGO2aJ7gSL6tVSoUSCfEn59Sjlg3tGvMU1EVAWdxJ1MIXBOcBU2Vy8i?=
 =?iso-8859-2?Q?BYXDKufz/ESjfsX5Wk7yvGw+345g4fkiWltnAoiOyNDqId5AcRqY2ckzuV?=
 =?iso-8859-2?Q?DGw7KlgQvAyFRnF3uGXrUi1823s1uN3HBWZ8jBhaNmaSm4t2TipdczYlLx?=
 =?iso-8859-2?Q?JA09Sv6BGns5FBI1MJQ3LFqhpRrBF/Sjn3LnW34YAv4NRfZVGakciQ9JV9?=
 =?iso-8859-2?Q?wT1RVm7xt2TYiIWGAWl5YXX08cJEmtAnNim/XwPNjllGBeHdOdP7BJKXjq?=
 =?iso-8859-2?Q?sW8l1AM+Ag5sMXj2Ey7YbdA0cnz5JOKMt+anTJvFHsFvJo9HUgQAtm89mU?=
 =?iso-8859-2?Q?7pGhL55XfSiOdbgY++M0LSRIPIt5Vq0IUHtgFryfCKaP/6MxCFzsodTybh?=
 =?iso-8859-2?Q?p+RLVbuh+iw6fXcssosVs5r0W1cZNCjvgJF9Y60/D5oxQqa9Y5AFdAQgn6?=
 =?iso-8859-2?Q?FUDY31k+Uymnl8oYwPWSCpDb2tcIZgU4ZvTnDKzZ7UlAOCJzmDNYjCPYYV?=
 =?iso-8859-2?Q?nY02R43OnY8jqSZrU5GaTylkO5BpAYRVG9NtDXKwdZDEpL1YNjCvRTNH6U?=
 =?iso-8859-2?Q?rKgMryYDbHKOYGdEGT5n5cFeUesl9Mw/YNAJlYtiRfsZwlxsmUD9MGt+Eh?=
 =?iso-8859-2?Q?EHIKltxzVK55ikAoUrUQLfCZc1CR0Jjbf9itmd2guTtb9J?=
Content-Type: multipart/alternative;
 boundary="_000_DSVPR11MB78121852F1314F97F2D681687FAF4E2DSVPR11MB781218_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DFGUpRWFZnt+2nwC9p2id8LsTXWS3XyokyWT/agxvsEZNZO7uGlxnxL7KdqtCIew6hhl5TYLfU1WRAL8v2TB55ORKBgwBLt7h2luIdY0y96yFOhIdX2msMEOAJMO/j9M3ntjui9MSoiv8lD0HtkV0Kfbzaggo22vYHmBWKwOPYqcZJMQ9l1pbtbpIJIphZOS8af0GsGk57htr1BCBLbzp74UYZ/0oyRMQUn05M3m+5nWvnbrqb2Ibob18obEcqepxPPNNoOLoBxzWEMGw7g3f5+Yr+AKBgfM5EmjbPFLo0Q7/34ej08MxrtWFvQg1HPXwz+nkOpajfeYcnEvVPoClA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN7PR11MB170846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28f1b9cb-0133-468d-7488-08df4eabcd1b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 06:33:09.7144 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 27rZ+kjy8ifiu47KX3+XFZ7w5hRMrRtjMxLvxkLqRo4wB1poGOHErjAQIajp9f8d5jRM+BJr1VZDakZA0g4mDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8109
X-OriginatorOrg: intel.com
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_DSVPR11MB78121852F1314F97F2D681687FAF4E2DSVPR11MB781218_
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable

Hi Lukasz,

Your decode is correct. The header is a PTM Request message (code 0x52) fro=
m 04:00.0. The root port rejects it as an Unsupported Request, and this tri=
ggers DPC. This is the same sequence that the igc v2 patch fixes [1]. The p=
atch has "Fixes: e1092d5e15e6", which is in v7.1. This agrees with your res=
ult: 7.0 is good and 7.3 is bad.

Status: Tony has applied v2 to the dev-queue branch of his net-queue tree, =
and Simon Horman gave a Reviewed-by. When it passes Intel validation, Tony =
will send it to netdev in a pull request for the net tree, and from there i=
t goes to mainline. I do not have a date yet. My guess is v7.5-rc1, but I a=
m notsure.

Stable: for 6.18 LTS this patch is not required since e1092d5e15e6 is not b=
ackported to 6.18 LTS. 7.3.y is required, but it is not a long term branch,=
 so I cannot promise that 7.3.y is still open at that time it merges to mai=
nline. But if when this patch merged into mainline and 7.3.y still in maint=
enance, I will send this patch to 7.3.y. If the patch misses v7.4, 7.4.y ne=
eds it too, and I will ask for that as well.

BTW Proxmox maintains their kernel tree as well, you can also report to the=
m for cherry-pick from [1].

Best regards,
Yifan


________________________________
From: =A3ukasz G=B3adysz <info@gladysz.info>
Sent: Sunday, November 29, 2026 4:19 PM
To: Li, Yifan2 <yifan2.li@intel.com>
Cc: intel-wired-lan@lists.osuosl.org <intel-wired-lan@lists.osuosl.org>; ne=
tdev@vger.kernel.org <netdev@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] igc: Disable PTM after the last device rese=
t on remove

Hello Yifan,

I observed the same PTM request and containment sequence on an Intel I226-V=
 [8086:125c] rev 04 on a BKHD C246-NAS-ITX motherboard during PCI passthrou=
gh to an OPNsense VM.

On 7.3.6-1-pve, as igc released the NIC at 04:00.0, root port 00:1c.0 logge=
d an Unsupported Request and triggered DPC (status 0x1f01). The TLP header =
was:

    0x34000000 0x04000052 0x00000000 0x00000000

This identifies a PTM request (0x52) from 04:00.0. About 14 ms later, vfio-=
pci attempted to reset the NIC and found its PCI configuration space inacce=
ssible. The first VM start failed. On retry, the VM started, but the guest =
driver failed to attach igc0.

Booting back into 7.0.14-30-pve restored passthrough and the 2.5 Gb/s WAN l=
ink with the same hardware and VM configuration. I have not tested v2 on th=
is board.

Host and guest logs:
https://forum.proxmox.com/posts/877102/

Is v2 queued for mainline? Once merged, could you nominate the fix for the =
7.3.y stable series?

Kind regards,
Lukasz

--_000_DSVPR11MB78121852F1314F97F2D681687FAF4E2DSVPR11MB781218_
Content-Type: text/html; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
2">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hi Lukasz,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Your decode is correct. The header is a PTM Request message (code 0x52) fro=
m 04:00.0. The root port rejects it as an Unsupported Request, and this tri=
ggers DPC. This is the same sequence that the igc v2 patch fixes [1]. The p=
atch has &quot;Fixes: e1092d5e15e6&quot;,
 which is in v7.1. This agrees with your result: 7.0 is good and 7.3 is bad=
.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Status: Tony has applied v2 to the dev-queue branch of his net-queue tree, =
and Simon Horman gave a Reviewed-by.&nbsp;When it passes Intel validation, =
Tony will send it to netdev in a pull request for the net tree, and from th=
ere it goes to mainline. I do not have
 a date yet. My guess is v7.5-rc1, but I am notsure.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Stable: for 6.18 LTS this patch is not required since e1092d5e15e6 is not b=
ackported to 6.18 LTS. 7.3.y is required, but it is not a long term branch,=
 so I cannot promise that 7.3.y is still open at that time it merges to mai=
nline. But if when this patch merged
 into mainline and 7.3.y still in maintenance, I will send this patch to 7.=
3.y. If the patch misses v7.4, 7.4.y needs it too, and I will ask for that =
as well.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
BTW Proxmox maintains their kernel tree as well, you can also report to the=
m for cherry-pick from [1].</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Best regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Yifan</div>
<div id=3D"appendonsend"></div>
<div><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> =A3ukasz G=B3adysz &lt;info@gladysz.info&gt;<br>
<b>Sent:</b> Sunday, November 29, 2026 4:19 PM<br>
<b>To:</b> Li, Yifan2 &lt;yifan2.li@intel.com&gt;<br>
<b>Cc:</b> intel-wired-lan@lists.osuosl.org &lt;intel-wired-lan@lists.osuos=
l.org&gt;; netdev@vger.kernel.org &lt;netdev@vger.kernel.org&gt;<br>
<b>Subject:</b> Re: [PATCH iwl-net v2] igc: Disable PTM after the last devi=
ce reset on remove
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"direction: ltr;">Hello Yifan,</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">I observed the same PTM request and containm=
ent sequence on an Intel I226-V [8086:125c] rev 04 on a BKHD C246-NAS-ITX m=
otherboard during PCI passthrough to an OPNsense VM.</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">On 7.3.6-1-pve, as igc released the NIC at 0=
4:00.0, root port 00:1c.0 logged an Unsupported Request and triggered DPC (=
status 0x1f01). The TLP header was:</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">&nbsp; &nbsp; 0x34000000 0x04000052 0x000000=
00 0x00000000</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">This identifies a PTM request (0x52) from 04=
:00.0. About 14 ms later, vfio-pci attempted to reset the NIC and found its=
 PCI configuration space inaccessible. The first VM start failed. On retry,=
 the VM started, but the guest driver
 failed to attach igc0.</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">Booting back into 7.0.14-30-pve restored pas=
sthrough and the 2.5 Gb/s WAN link with the same hardware and VM configurat=
ion. I have not tested v2 on this board.</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">Host and guest logs:</div>
<div style=3D"direction: ltr;"><a href=3D"https://forum.proxmox.com/posts/8=
77102/" data-auth=3D"NotApplicable" id=3D"OWAbee7834e-c07b-6fc7-642b-42ca03=
9641c9" class=3D"OWAAutoLink">https://forum.proxmox.com/posts/877102/</a></=
div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">Is v2 queued for mainline? Once merged, coul=
d you nominate the fix for the 7.3.y stable series?</div>
<div style=3D"direction: ltr;"><br>
</div>
<div style=3D"direction: ltr;">Kind regards,</div>
<div style=3D"direction: ltr;">Lukasz</div>
</body>
</html>

--_000_DSVPR11MB78121852F1314F97F2D681687FAF4E2DSVPR11MB781218_--
