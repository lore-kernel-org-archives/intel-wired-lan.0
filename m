Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D51606A332
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 09:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yDn79kzC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f6v2RdkG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15C6B60624;
	Mon, 21 Dec 2026 09:38:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SUDwRKgtD9KB; Mon, 21 Dec 2026 09:38:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1E19360622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797845884;
	b=F3yFA+bK0DVRWp7MRBeh91PzUPVjuAXax1TKp+3KBdErjGIgmdplqEmXwiJei0OMY6OT
	 whF8BD49PvaipkzNhUYNbNF0nGUT+48/1Pro9XBG3PHA7iHCZjzxVYgrRAw4OhJ6CBj6g
	 kEWE1quV5I/645KXFoxzF50KwRpLWTxD4qF1dwnvCP7NO80kjeLMeucVz6ba9cYm6YOVr
	 /ErQdXHzxay6Z+VNTVRZJ56P6TTRynjV5mPLDi/CUwRjFWW2vQl1WVj/ZVjbsmUh2UO9c
	 oPqTQwYHP8ckuOUjVFvtF/6z2xBMNM0f1AMO1bd7d86O865RPDlo573ahio46W+mXtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845884;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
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
	bh=iQMXyQXsOIoi1TLCoYxAMW3knDM0fWb60d3ill7KFYc=;
	b=BwjKI1iqszJEwLcCTSSQQ/0iACY+EvD8ZxoF74gr2B+17y7igQ2R+RVNi1dReygRiFvQ
	 nKX8832EkJ8K49Pv5Wd3e8z58disM5LkYvDNpbL1W5HXVL3g1l26e8onyeGOhdOvKsJka
	 k8osBYJzyjDIFwLqE/DnCon5HQY4lYlx1wZ+fbAC+AHgzBea8hDHyEmA9gk9Bm2yrUyvv
	 OOcWpUxv3AkOlfB7PCQAngH7Xh4cCmbq2Jr27E7Xbtlq446U9ed1fhPeLvSTAwfZU6ynD
	 ZSCYgOCU6tqDyVEeqhljs9AUdoCXJW7qS/A6olcR8sukOMA18Jt/FBF6Xqy9eWCRgNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797845884;
	bh=iQMXyQXsOIoi1TLCoYxAMW3knDM0fWb60d3ill7KFYc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yDn79kzCR75evsn8aj/SAP0aG/HnOl7p/jtnOtIoXWw8rU0AcQUbgsK5RTe+hBBpR
	 pELR9Bc72GFz6bM5WhwVDkryErh7GeGCAYlkWO6afM/Sf6ozLxIUaJHPP/XPvBfdTN
	 emAimn2C2Zmt8UwazXtwifqgLd6iJPQq+MfU22RT9pHTMo7JpV2RVg6HpVE9nv1011
	 sHk3eTCQEK5Zp2Lyw9437X+M46AiCne+vl1yGH63gdYsb1yPr4OUSsUdcKyc8Fy3RQ
	 NSUbKh5nJyodn9bI2MdSgQ+8wSV5AESRw/DrqcDI+PUsB8CWZu27hkrKFe7crY6n9c
	 xexf7aLrl5LXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E19360622;
	Mon, 21 Dec 2026 09:38:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B1D442A8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:38:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A304F405B2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jtu729wsl3xQ for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 09:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 93066405B9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=f6v2RdkG
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 93066405B9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797845882; x=1829381882;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=iQMXyQXsOIoi1TLCoYxAMW3knDM0fWb60d3ill7KFYc=;
 b=f6v2RdkGFZJi4dFc3VMZjPH46R4W411hDrTIIis4sEM57u6bTwbe1CVg
 ZvFb+GyetPbDMUDxwFd9g1U7Iy4LN8pI4JPtk0HWNkO5YxPWE0LjMbx0c
 UEL0+qJN4YuNeBsTY+ZBzuNtwbTdzoHhFyaGntIjl2N3ydjIeu3rFrKBE
 CjI5M8SEYg+BUtJ7HZXDUUVW0U/XlpVDbx0wFv0gHaOa9h3dNHd6ITQ26
 1uyP3biZvOBsJHjqWM6g8F380xi6SB6YFDcwnI/TYqeUKcwQQSS6Cso50
 3YqhV4pgq138RZ0CjXAMDY4wRtybErhT7cxTkSYtc/B0LP62Mr4shqRIi A==;
X-CSE-ConnectionGUID: 9uUggHZoR+m/D/0PVHjBtA==
X-CSE-MsgGUID: 8Q80Sq68TO6sZPnlNkbFEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6788849"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6788849"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:38:00 -0800
X-CSE-ConnectionGUID: gSkszsY8SS2yz1AUwhr+Jg==
X-CSE-MsgGUID: dyfpWL1rQiucmAaOr1EWcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18938782"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:38:00 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:37:59 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:37:59 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:37:57 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by SA3PR11MB7655.namprd11.prod.outlook.com (2603:10b6:806:307::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:37:54 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:37:54 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Korba, Przemyslaw"
 <przemyslaw.korba@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Salin, Samuel" <samuel.salin@intel.com>
Subject: RE: [PATCH iwl-net 3/5] idpf: serialize PHC cache updates with clock
 changes
Thread-Topic: [PATCH iwl-net 3/5] idpf: serialize PHC cache updates with clock
 changes
Thread-Index: AQHdj09NH8ubEbVay0WGLVenakFKXrdkQW+AgAF0AVCAAD7zAIABSUSw
Date: Mon, 21 Dec 2026 09:37:54 +0000
Message-ID: <SA1PR11MB6613A80BF988B7468AA1C8D884592@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-4-konstantin.ilichev@intel.com>
 <e77687bc-f333-4342-b85c-39e63071d8f3@linux.dev>
 <SA1PR11MB661319739B937FA03773A914845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
 <b4eef4e6-b7b3-447c-993c-1dfd6d95cb8a@linux.dev>
In-Reply-To: <b4eef4e6-b7b3-447c-993c-1dfd6d95cb8a@linux.dev>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|SA3PR11MB7655:EE_
x-ms-office365-filtering-correlation-id: e789a757-7bae-4ea4-d0bf-08df5f4616c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: zkGP3UwWxgZiLx0TSAFzLBeAXo0daeYp8f8fnQd6m+tzf1TafNy1GpfLXosKrj+Yf68e46UgvEWhq5kMZodNCqPLgrhbGJzXLm4XyXnqqqRuQk+x925+i8f2ehj+ohFZ7mpbKMx1O2j0ez+SpMLJjSz0s6b9R9BNA/MpACF+2kYSipU2H7fH99T3YBMvgXGNYKy5hZ42C67ADYIw7os0P8xODu7WSBK/ufodtXpz/YdOEXCAwGLZ+gOd0aSNbFuDyMchyNGfosHGsV3P/pORYKL64EPWPb2JwBSmzVzQDk4z+epl1y6QEY8x/nUyCzjKwMIzTILNlrKr1NQIK3KGhWv6pKk+YIejFn3yojvG841ag5Glvot9M5BdGKraEqCaZ2haRlDupTte0A2M36y2V8eNoDsYupjmsQsy0Qi6BALznv/uwdDDztflPv4jkx1n+VfSX1sle4wkg1U+RkwZ84LNU9ASD0SkFbcD+xYK4wxAHA6Xez+x8QoMTe9YaYYUeyThhlX3mrH1OTjI0vFxLtpXD8UNwlMOR7inS1hBpi6ojsxj5gf0bkA78VR+XqwYz4z+zaMvNJb9wM8GynIfVQaLvzwZ/whccU044Jf0BdEGNF8WdeImhJKVREyiGhr+vuAOZ9DIK1bn6yVNaghoQOCdJBClxSyDsEkbtEH/dxe0QvBCfJr6+b25viNYZBP9xeG722l0NmOiXjF7+PFsh1JbhSNo+yXGAKx4ChxCNVE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UFM5aExIVVQ2Qzh3TUt2N2RGcUZ0UG8zOThSVUxGVG55YlhmNFhKeXBOTHY3?=
 =?utf-8?B?aWIyN3JzYUErYkl4cW5DM0Fra0FsRzRrUlhwS0JURzYzbmEwVlY2T1RQRXZJ?=
 =?utf-8?B?L2pjb0RmNVplRzdPazdybkFyanBUclJmeFlqL2NNNEhSK2sxZnF4aXBmKzlW?=
 =?utf-8?B?dlpNd3cyMzhLVlBQYTFuSjF0QXVSNkp6Z3dXeXR2QytySElGdU1xanhWYjdm?=
 =?utf-8?B?WjFOQ0p0RDJITTJ2QVBrMElodDFJV3RQYTRsajF3aW02R2tud0U1a0d1M252?=
 =?utf-8?B?M2libU1NVENLWjVrcU1uaXZ2ekNnaEtzem0xd2RxR3A1ZnNYMkRjbVJLMHJ5?=
 =?utf-8?B?TXRlaWN1dytWc1VkcjZQaGpEaVI3b2tuUWRKU2wwa2lMNnl2Vm85T2ozWUhJ?=
 =?utf-8?B?OWNId3ZkVEJGeWYrS1Bad2pub0xiTGkwY2N6U05CUlQ1U1ZVUTNJcE9MYWxE?=
 =?utf-8?B?WU95U21oRnFkSWx4UDNHMmYzdGFFOHhBZXpXUldqTUJaOCt6V0ZuMm16V0lN?=
 =?utf-8?B?UkNvQ0ZoQmtFVGtaNGhTb3RrQUZmUDlSUWxISldiWE1hekVDWnROUjN5eUdl?=
 =?utf-8?B?U0Vid1c0TTBBSlZYWU9IbHFvN1E2YndhU2JNTWpaNHdhOUFBckJha0FwMUda?=
 =?utf-8?B?czU5U3ljUVVOSG1EYWlSZXR4Uk1RYzRoUU9lVmI4SUYxbkxZSHhYSGZGMUZF?=
 =?utf-8?B?RnlybTlBaXhyMHhQLzBKQ1BWcjU1MlI0TjNaRk1wUXBsZWtyWUN5d1A0bWI1?=
 =?utf-8?B?TmlnUGRNTzhJbWFhdlVJUkJNejNMVnA5ellXeVZqYVNxOHV4RGkxb1BCekNQ?=
 =?utf-8?B?ZXZaZDhqbmtQN1NGaWlJR1piYU5Fd1VsOUxEOHVXYlpxaG9MeDhPeGxmRno5?=
 =?utf-8?B?dGltTlA5K0FXeFhBaW9tQ3RueitKM2hHbEFiNFdyK0JZSEx3cXNNU3pZZUlz?=
 =?utf-8?B?TlZCUlZuWVRZSjk5QXlFV1dUQkY2K1EySDZ0TG00UDF2WG10d3pyN0dzWnRz?=
 =?utf-8?B?OXBsQzY1R290MnN4SkkrdmFtR1ZzclhUU2I5U25QYWpaQlZ0Q3RHL3VINlVC?=
 =?utf-8?B?QUxydUNmNDdZeEoxeGtOcHdsNkRDb1Joa1UxVTFmUm5WS29pOVFHaFVPcVV2?=
 =?utf-8?B?Mm9xQXYvSzc3bXl5dm04Y1dUclpiL0dFR3JIVlAyOTRiZ2hOMnBWRUxSeHNi?=
 =?utf-8?B?c1VkY09xM2llWkNMSnlJSFFBVklGZ1E5NVhUcXNhTzNXcUNjUzZNaUdQLzlY?=
 =?utf-8?B?K1o4MlF4d05SMW5VY05OTGo2RU9nMGM4Q09NUVFXcEIwZEcxdy8zRHZXbG81?=
 =?utf-8?B?Mmo3ZGtHdjlzekZkS21CTFhpaWRkNE9LNmFxVGNYRXJyTk5CcEswcUVLNHM1?=
 =?utf-8?B?NE1KQkpqTURtZVZicnNHVUdweVdWbkN2ckRBTWpMZ2txQW5WV05sQ3U3V1pl?=
 =?utf-8?B?N3BaU2JjZytpQUVJUXd1c3ROY21qd0t1VWRxM3o0YWtoSXRzZWVLNnZ6QzBT?=
 =?utf-8?B?NTBlaEtQNnJka3BBZjArZko1NUlvVi9tMEJIU2hYVldWM1RSeGR2b2hnZ3dk?=
 =?utf-8?B?MDBxNXZOb2ZpM0c3VXFMZUR6S1M2SkV4Mkk2SXIrRWd0djZDUTJjY203L2xs?=
 =?utf-8?B?WlA2WkJwM1JiNFRLOXFLMjRELzE1UjdDWmgxN29KM3BvVzNsb1F6VHVnd0Fl?=
 =?utf-8?B?dk9pWlVjYjdsbnF5MEpEMlZDNDBPNkVrUkRJSUJ4MnFYVXlvbjQ5QjkvcU1i?=
 =?utf-8?B?bXZ6endGSzFMYkx4RGpmdFdnSmg5cHl2RnJlY2U3OXltcE95ZDdEcUI1QmUz?=
 =?utf-8?B?cGNON2plcDlIdDVmTWhEV2FBNGJlYU5tS1kxcTN2U0RiZy9yaFZTZVpJZDVY?=
 =?utf-8?B?NDJhckZZaXZXQ1hrRTZldTV6eWJoRnErL1FZcTdmK3k0VWg2bm5Ob2pmVTVF?=
 =?utf-8?B?WTlNYk5GRXkzaVhHVWZ5cnBzMllGdW1JaDYwVmtIMFNuZmpWcHNiZFlSc2Nj?=
 =?utf-8?B?WFhpZzRwbytYR1l1ZEs2R2x5VkhNWi9rdnBveXl2ZkU2QUZqYWdkVC9mNmc3?=
 =?utf-8?B?cXo3dWdFUHdmSXk2VjdFS0o2Qlh3RWtGM05uNG5yUjhwTC92bGpuU3U3U0VB?=
 =?utf-8?B?TTJlUDgwTEROQmd5VjIzeWdsNzNUbHZISXF3S2kxMkxVcXNZMUVIcllHQ0hW?=
 =?utf-8?B?cVlrMG1JczJORWNvTnZKUDEwOGJ2OTl3UDhrZzRuYWg1ZzI5QmRCNmJxWmFt?=
 =?utf-8?B?QXYvUm9XdVRkV015dEh1bWtSN2VGOGZLWUI4TUtLK3FjdUx0VUpQbGhGTFNx?=
 =?utf-8?B?VE4zQzZHNFROczhXaFpzWVBtdlQxRE5jSDdjL3FkdndEQWo2Wi9UUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eo6Q9s6Cj+1V9QJ9KfiiYzmh3eqvcwWAt9fqiBN/FCfsnVE6W1DHiLVZ0hp6bVdIpUn9STGTTjxehpxTISCTX4+4lav79lo/D+gEG7H+7M19ZZgDHZD1LNSbDBl/L1LgWjsOvS5WXtfppOD+gWqx1giF3P3xoWYDnwyN0GLcgAPxJE1L2mgS6adNE/fPI9x/1PIaV8ppTvIyemI+1AB7yVWN0xGnFbfy8yAF8DgUcpl3jTG76hSDk19LAVVmqJu3HKdxhprYH31cQ/99IjkHmTNO31k1j4v5LMY+DDrPmFPM9erYHOxWwkgVNb1qyBJn5TV5ePsjdfXHd5aVabHLHg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e789a757-7bae-4ea4-d0bf-08df5f4616c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:37:54.3567 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8L3+4Y2xnj6rzvRd6aHjwEXOCvUXjMlrpsQL27JTXmC5DGuL8pTL3PvE2bKBT1d7Og9KOdymEMEMIjWidM94HJB5nlaJ42kRhi4/bBpza0c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7655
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+Pj4+IFRoZSBQVFAgYXV4aWxpYXJ5IHdvcmtlciBjYW4gcmVhZCB0aGUgUEhDIGJlZm9yZSBh
IHNldHRpbWUgb3INCj4+Pj4gYWRqdGltZSBvcGVyYXRpb24gYW5kIHB1Ymxpc2ggdGhhdCB2YWx1
ZSBhZnRlciB0aGUgb3BlcmF0aW9uIGhhcw0KPj4+PiBjaGFuZ2VkIHRoZSBjbG9jayBhbmQgcmVm
cmVzaGVkIHRoZSBjYWNoZS4gVGhlIG9sZCB2YWx1ZSBpcyB0aGVuDQo+Pj4+IHB1Ymxpc2hlZCBp
biB0aGUgYWRhcHRlciBjYWNoZSB3aXRoIGEgcmVjZW50IGppZmZpZXMgdmFsdWUgYW5kIHByb3Bh
Z2F0ZWQgdG8NCj4gUnggcXVldWVzLg0KPj4+Pg0KPj4+PiBUeCBhbmQgUnggdGltZXN0YW1wIGV4
dGVuc2lvbiB1c2VzIHRoZSBjYWNoZWQgUEhDIHRpbWUgdG8NCj4+Pj4gcmVjb25zdHJ1Y3QgNjQt
Yml0IHRpbWVzdGFtcHMgZnJvbSAzMi1iaXQgaGFyZHdhcmUgdmFsdWVzLiBJZiB0aGUNCj4+Pj4g
Y2FjaGVkIHRpbWUgaXMgbW9yZSB0aGFuIGFwcHJveGltYXRlbHkgMi4xNDcgc2Vjb25kcyBmcm9t
IHRoZQ0KPj4+PiBjYXB0dXJlZCB0aW1lc3RhbXAsIHRoZSBleHRlbnNpb24gY2FuIHNlbGVjdCB0
aGUgd3JvbmcgMzItYml0IHdyYXAuDQo+Pj4+IFRoZSBUeCBmcmVzaG5lc3MgY2hlY2sgY2FuIGFj
Y2VwdCB0aGUgc3RhbGUgdmFsdWUgYmVjYXVzZSBpdHMgamlmZmllcyB2YWx1ZQ0KPiB3YXMganVz
dCB1cGRhdGVkLg0KPj4+Pg0KPj4+PiBTZXJpYWxpemUgY2xvY2sgY2hhbmdlcyBhbmQgY2FjaGUg
dXBkYXRlcyB3aXRoIGEgbXV0ZXgsIHdoaWNoIGNhbiBiZQ0KPj4+PiBoZWxkIGFjcm9zcyBtYWls
Ym94IG9wZXJhdGlvbnMuIEhvbGQgaXQgYWNyb3NzIGJvdGggdGhlIFBIQyByZWFkIGFuZA0KPj4+
PiB0aGUgY2FjaGUgcHVibGljYXRpb24gc28gdGhhdCBhbiBvbGRlciByZWFkIGNhbm5vdCBvdmVy
d3JpdGUgYSBuZXdlcg0KPj4+PiBjYWNoZSB1cGRhdGUuIFVzZSBhIHNlcGFyYXRlIHNwaW5sb2Nr
IHRvIHB1Ymxpc2ggYW5kIHJlYWQgdGhlIFR4DQo+Pj4+IGNhY2hlZCBQSEMgdGltZSBhbmQgamlm
ZmllcyBhcyBhIGNvbnNpc3RlbnQgcGFpciB3aXRob3V0IHdhaXRpbmcgZm9yDQo+Pj4+IHRoZSBt
YWlsYm94IHVuZGVyIHRoYXQgbG9jay4NCj4+Pj4NCj4+Pj4gQSBzbG93IHNldHRpbWUgb3IgYWRq
dGltZSBtYWlsYm94IHRyYW5zYWN0aW9uIGNhbiBkZWxheSB0aGUgcGVyaW9kaWMNCj4+Pj4gcmVm
cmVzaCBldmVuIHdoZW4gUEhDIHJlYWRzIHVzZSBNTUlPLiBUaGUgZGVzaWduIHJlbGllcyBvbiB0
aW1lbHkNCj4+Pj4gY29udHJvbC1wbGFuZSByZXBsaWVzOiBhIHByb2xvbmdlZCBzdGFsbCBjYW4g
Y2F1c2UgVHggdGltZXN0YW1wcyB0bw0KPj4+PiBiZSBkaXNjYXJkZWQgYW5kIFJ4IHRpbWVzdGFt
cHMgdG8gYmUgZXh0ZW5kZWQgZnJvbSBhIHN0YWxlIGNhY2hlLg0KPj4+Pg0KPj4+PiBUaGlzIGRv
ZXMgbm90IHN5bmNocm9uaXplIHBhY2tldCB0aW1lc3RhbXAgY2FwdHVyZSB3aXRoIGNsb2NrDQo+
Pj4+IGNoYW5nZXMgb3IgY2hhbmdlIHRoZSBoYW5kbGluZyBvZiBzbG93IG9yIGZhaWxlZCBQSEMg
cmVhZHMgb3INCj4+Pj4gbG9ja2xlc3MgcGVyLXF1ZXVlIFJ4IGNhY2hlIGFjY2Vzcy4NCj4+Pj4N
Cj4+Pj4gVGhlIGlzc3VlIHdhcyBpZGVudGlmaWVkIGJ5IEdpdEh1YiBDb3BpbG90IHRocm91Z2gg
QUktYXNzaXN0ZWQNCj4+Pj4gc3RhdGljIGNvZGUgYW5hbHlzaXMuIEl0IGhhcyBub3QgYmVlbiBv
YnNlcnZlZCBvbiBoYXJkd2FyZSwgYW5kIHRoZQ0KPj4+PiBmaXggaGFzIG5vdCBiZWVuIHRlc3Rl
ZCBvbiByZWFsIGhhcmR3YXJlLg0KPj4+Pg0KPj4+PiBGaXhlczogMWE0OWNmODE0ZmUxICgiaWRw
ZjogYWRkIFR4IHRpbWVzdGFtcCBmbG93cyIpDQo+Pj4+IFNpZ25lZC1vZmYtYnk6IEtvbnN0YW50
aW4gSWxpY2hldiA8a29uc3RhbnRpbi5pbGljaGV2QGludGVsLmNvbT4NCj4+Pj4gLS0tDQo+Pj4+
ICAgIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYvaWRwZl9wdHAuYyB8IDgzICsrKysr
KysrKysrKysrKysrKy0tLS0NCj4+Pj4gICAgZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRw
Zi9pZHBmX3B0cC5oIHwgIDQgKysNCj4+Pj4gICAgMiBmaWxlcyBjaGFuZ2VkLCA3MyBpbnNlcnRp
b25zKCspLCAxNCBkZWxldGlvbnMoLSkNCj4+Pg0KPj4+IFsuLi5dDQo+Pj4NCj4+Pj4gQEAgLTM4
Miw4ICszODYsMTAgQEAgc3RhdGljIGludA0KPj4+PiBpZHBmX3B0cF91cGRhdGVfY2FjaGVkX3Bo
Y3RpbWUoc3RydWN0DQo+Pj4gaWRwZl9hZGFwdGVyICphZGFwdGVyKQ0KPj4+PiAgICAJICogVGhl
c2UgdmFsdWVzIGFyZSB1c2VkIHRvIGV4dGVuZCBUeCB0aW1lc3RhbXAgdmFsdWVzIHRvIDY0IGJp
dA0KPj4+PiAgICAJICogZXhwZWN0ZWQgYnkgdGhlIHN0YWNrLg0KPj4+PiAgICAJICovDQo+Pj4+
IC0JV1JJVEVfT05DRShhZGFwdGVyLT5wdHAtPmNhY2hlZF9waGNfdGltZSwgc3lzdGltZSk7DQo+
Pj4+IC0JV1JJVEVfT05DRShhZGFwdGVyLT5wdHAtPmNhY2hlZF9waGNfamlmZmllcywgamlmZmll
cyk7DQo+Pj4+ICsJc3Bpbl9sb2NrX2JoKCZhZGFwdGVyLT5wdHAtPmNhY2hlZF9waGNfc25hcHNo
b3RfbG9jayk7DQo+Pj4+ICsJYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3RpbWUgPSBzeXN0aW1l
Ow0KPj4+PiArCWFkYXB0ZXItPnB0cC0+Y2FjaGVkX3BoY19qaWZmaWVzID0gamlmZmllczsNCj4+
Pj4gKwlzcGluX3VubG9ja19iaCgmYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3NuYXBzaG90X2xv
Y2spOw0KPj4+Pg0KPj4+PiAgICAJaWRwZl9mb3JfZWFjaF92cG9ydChhZGFwdGVyLCB2cG9ydCkg
ew0KPj4+PiAgICAJCXN0cnVjdCBpZHBmX3FfdmVjX3JzcmMgKnJzcmM7DQo+Pj4NCj4+PiBbLi4u
XQ0KPj4+DQo+Pj4+IEBAIC02MjUsMTAgKzY2NiwxNiBAQCB1NjQgaWRwZl9wdHBfdHN0YW1wX2V4
dGVuZF8zMmJfdG9fNjRiKHU2NA0KPj4+IGNhY2hlZF9waGNfdGltZSwgdTMyIGluX3RpbWVzdGFt
cCkNCj4+Pj4gICAgICovDQo+Pj4+ICAgIHU2NCBpZHBmX3B0cF9leHRlbmRfdHMoc3RydWN0IGlk
cGZfdnBvcnQgKnZwb3J0LCB1NjQgaW5fdHN0YW1wKQ0KPj4+PiAgICB7DQo+Pj4+ICsJdW5zaWdu
ZWQgbG9uZyBjYWNoZWRfcGhjX2ppZmZpZXMsIGRpc2NhcmRfdGltZTsNCj4+Pj4gICAgCXN0cnVj
dCBpZHBmX3B0cCAqcHRwID0gdnBvcnQtPmFkYXB0ZXItPnB0cDsNCj4+Pj4gLQl1bnNpZ25lZCBs
b25nIGRpc2NhcmRfdGltZTsNCj4+Pj4gKwl1NjQgY2FjaGVkX3BoY190aW1lOw0KPj4+PiArDQo+
Pj4+ICsJc3Bpbl9sb2NrKCZwdHAtPmNhY2hlZF9waGNfc25hcHNob3RfbG9jayk7DQo+Pj4+ICsJ
Y2FjaGVkX3BoY190aW1lID0gcHRwLT5jYWNoZWRfcGhjX3RpbWU7DQo+Pj4+ICsJY2FjaGVkX3Bo
Y19qaWZmaWVzID0gcHRwLT5jYWNoZWRfcGhjX2ppZmZpZXM7DQo+Pj4+ICsJc3Bpbl91bmxvY2so
JnB0cC0+Y2FjaGVkX3BoY19zbmFwc2hvdF9sb2NrKTsNCj4+Pg0KPj4+IHNvIG5vdyBldmVyeSB0
eHEgd29ya2VyIHdpbGwgZmlnaHQgZm9yIGEgYWRhcHRlci13aWRlIHNwaW4gbG9jayBwZXINCj4+
PiBlYWNoIFRYIHRpbWVzdGFtcD8gdGhpcyBsb2NrIHdpbGwgYmUgY29udGVuZGVkIG9uIGFueSBt
ZWFuaW5nZnVsIGFtb3VudCBvZg0KPiB0cmFmZmljLg0KPj4+IHBsZWFzZSwgY29uc2lkZXIgdXNp
bmcgc2VxbG9jayB0byBub3Qgc3RhcnZlIHJlYWRlcnMuDQo+Pg0KPj4gVGhhbmsgeW91IGZvciB0
aGUgcmV2aWV3ISBJIGFncmVlIHRoYXQgYW4gYWRhcHRlci13aWRlIGxvY2sgd291bGQgYmUNCj4+
IGNvbmNlcm5pbmcgaWYgdGhlIFR4IHF1ZXVlcyB0b29rIGl0IGluZGVwZW5kZW50bHkgb24gdGhl
IGNvbXBsZXRpb24NCj4+IHBhdGguIEhvd2V2ZXIsIEkgZG9uJ3QgdGhpbmsgdGhhdCBpcyB0aGUg
Y2FzZSBmb3IgdGhpcyBwYXRjaC4NCj4+DQo+PiBUaGUgb25seSByZWFkZXIgaXMgaWRwZl9wdHBf
ZXh0ZW5kX3RzKCksIHdoaWNoIGlzIGNhbGxlZCB3aGVuIGEgVHgNCj4+IHRpbWVzdGFtcCBtYWls
Ym94IHJlc3BvbnNlIGlzIHByb2Nlc3NlZC4gVGhvc2UgcmVzcG9uc2VzIGFyZSBoYW5kbGVkDQo+
PiBieSB0aGUgYWRhcHRlcidzIG1ieF90YXNrLCByYXRoZXIgdGhhbiBieSBpbmRpdmlkdWFsIFR4
IHF1ZXVlIHdvcmtlcnMuDQo+PiBDb25zZXF1ZW50bHksIHRoZSBUeCBxdWV1ZXMgZG8gbm90IGNv
bmN1cnJlbnRseSBhY3F1aXJlIHRoaXMgbG9jayB0bw0KPj4gcmVhZCB0aGUgc25hcHNob3QuDQo+
Pg0KPj4gVGhlIGxvY2sgcHJvdGVjdHMgb25seSB0aGUgY29weSBvZiB0aGUgY2FjaGVkIFBIQyB0
aW1lIGFuZCBpdHMgamlmZmllcy4NCj4+IEl0IGlzIG5vdCBoZWxkIGFjcm9zcyB0aGUgUEhDIHJl
YWQgb3IgYW55IG1haWxib3ggb3BlcmF0aW9uLiBJdCBjYW4NCj4+IHN0aWxsIGNvbnRlbmQgd2l0
aCBhIGNhY2hlIHVwZGF0ZSwgYnV0IHRoZSBwZXJpb2RpYyB1cGRhdGUgcnVucyBldmVyeQ0KPj4g
NTAwIG1zLCB3aXRoIGFkZGl0aW9uYWwgdXBkYXRlcyBvbiBjbG9jayBjaGFuZ2VzLiBUaGUgbG9j
ayBpcyBhbHNvDQo+PiB0YWtlbiBvbmx5IHdoZW4gcHJvY2Vzc2luZyBhIHJldHVybmVkIGhhcmR3
YXJlIFR4IHRpbWVzdGFtcCwgbm90IGZvcg0KPj4gZXZlcnkgdHJhbnNtaXR0ZWQgcGFja2V0Lg0K
Pj4NCj4+IEEgc2VxbG9jayB3b3VsZCBhbHNvIGJlIGEgdmFsaWQgd2F5IHRvIHJlYWQgdGhlIHBh
aXIgY29uc2lzdGVudGx5Lg0KPj4gR2l2ZW4gdGhlIGV4aXN0aW5nIHNlcmlhbGl6YXRpb24gb2Yg
dGhlIHJlYWRlcnMgYW5kIHRoZSBzaG9ydCBjcml0aWNhbA0KPj4gc2VjdGlvbiwgdGhvdWdoLCBJ
J2QgcHJlZmVyIHRvIGtlZXAgdGhlIHNwaW5sb2NrIGZvciB0aGlzIGZpeCByYXRoZXINCj4+IHRo
YW4gaW50cm9kdWNlIGEgcmV0cnkgbG9vcC4NCj4+DQo+PiBXb3VsZCB5b3UgYmUgT0sgd2l0aCBr
ZWVwaW5nIGl0IGFzIGlzPyBQbGVhc2UgbGV0IG1lIGtub3cgaWYgSSBtaXNzZWQNCj4+IGFub3Ro
ZXIgcGF0aCB0aGF0IGNhbGxzIGlkcGZfcHRwX2V4dGVuZF90cygpIGNvbmN1cnJlbnRseS4NCj4g
DQo+IElmIEkgcmVhZCBjb2RlIHByb3Blcmx5LCBpZHBmX3B0cF9leHRlbmRfdHMoKSBpcyBjYWxs
ZWQgaW4gYSBjYWxsYmFjayBmb3IgbWVzc2FnZQ0KPiBwcm9jZXNzaW5nLCB0aGUgbWVzc2FnZXMg
Y2FuIGJlIHNlbnQgYnkgbXVsdGlwbGUgdnBvcnRzIGluIHBhcmFsbGVsLCBiZWNhdXNlIGVhY2gN
Cj4gdnBvcnQgc2V0cyB1cCBpdHMgb3duIHRzdGFtcF90YXNrLiBEbyBhbGwgdGhlIHJlc3BvbnNl
cyBlbmQgdXAgaW4gYSBzaW5nbGUNCj4gbWJ4X3Rhc2sgdGhlbj8gSWYgeWVzLCB3aGF0IGlzIHRo
ZSBwZXJmb3JtYW5jZSBvZiB0aGlzIGRlc2lnbiBpbiB0ZXJtcyBvZiBUeA0KPiB0aW1lc3RhbXBz
IHBwcz8gSSBiZWxpZXZlIGl0J3MgcXVpdGUgbG93IHdpdGggaHVnZSB2YXJpYW5jZSBpbiBsYXRl
bmN5IG9mDQo+IGRlbGl2ZXJpbmcgdGltZXN0YW1wcyBiYWNrIHRvIHNvY2tldCdzIHF1ZXVlLi4u
DQoNClllcywgdGhhdCdzIGNvcnJlY3QuIEVhY2ggdnBvcnQgaGFzIGl0cyBvd24gdHN0YW1wX3Rh
c2sgYW5kIGNhbg0KaW5pdGlhdGUgcmVxdWVzdHMgaW5kZXBlbmRlbnRseSwgYnV0IHRoZSByZXNw
b25zZXMgZm9yIGEgZ2l2ZW4gYWRhcHRlcg0KYXJlIHByb2Nlc3NlZCBieSBpdHMgc2luZ2xlIG1i
eF90YXNrLiBUaGUgdGltZXN0YW1wIGNhbGxiYWNrIHJ1bnMNCmFzIHBhcnQgb2YgdGhhdCBtYWls
Ym94IHByb2Nlc3NpbmcsIHNvIHRoZSB2cG9ydCB0YXNrcyBkbyBub3QNCmNvbmN1cnJlbnRseSBj
YWxsIGlkcGZfcHRwX2V4dGVuZF90cygpLg0KDQpUaGUgbWFpbGJveCByb3VuZCB0cmlwIGFuZCBz
ZXJpYWxpemVkIHJlc3BvbnNlIHByb2Nlc3NpbmcgY2FuIGluZGVlZA0KbGltaXQgdGhlIFR4IHRp
bWVzdGFtcCByYXRlIGFuZCBpbnRyb2R1Y2UgdmFyaWFiaWxpdHkgaW4gZGVsaXZlcnkNCmxhdGVu
Y3kuIFRoZSByYXRlIGFuZCBsYXRlbmN5IGRlcGVuZCBvbiBmYWN0b3JzIGluY2x1ZGluZyBjb250
cm9sLXBsYW5lDQpyZXNwb25zZSB0aW1lLCBiYXRjaGluZywgd29ya3F1ZXVlIHNjaGVkdWxpbmcg
YW5kIHRoZSBudW1iZXIgb2YNCmF2YWlsYWJsZSB0aW1lc3RhbXAgbGF0Y2hlcy4NCg0KVGhpcyBw
YXRjaCBkb2VzIG5vdCBjaGFuZ2UgdGhlIGV4aXN0aW5nIG1haWxib3ggcHJvY2Vzc2luZy4gSXQg
YWRkcyBhDQpsb2NrIG9ubHkgYXJvdW5kIHRoZSBjb3B5IG9mIHRoZSBjYWNoZWQgUEhDIHRpbWUg
YW5kIGl0cyBqaWZmaWVzLiBUaGUNCmxvY2sgaXMgbm90IGhlbGQgYWNyb3NzIGEgbWFpbGJveCBv
cGVyYXRpb24uIFNpbmNlIHRoZSB0aW1lc3RhbXANCnJlYWRlcnMgYXJlIGFscmVhZHkgc2VyaWFs
aXplZCBpbiB0aGUgY3VycmVudCBwYXRoLCBJJ2QgcHJlZmVyIHRvDQprZWVwIHRoZSBzcGlubG9j
ayBmb3IgdGhpcyBjb3JyZWN0bmVzcyBmaXguDQoNCg==
