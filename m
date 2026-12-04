Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AB2606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eNbaiJVp;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HdJ1Eov3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BF8F40DD4;
	Fri,  4 Dec 2026 14:53:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TEUgklIEUryq; Fri,  4 Dec 2026 14:53:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08C4240DDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796395981;
	b=Dzg4NbYRfLBWWM5lbc9THgTNOgD1UqB9GFxikfHeUi1SQiHe02aGMSMSiX/XDwF9s1L/
	 aYN7FkiYglmtS5jqlaaxkBTXnLCakX9KfsFLdAz4UQsCs290HMeiYVqIIn2UkUKj7GGos
	 6HODUj0fNEJrFn6zkaD8cPevynQD6RIxSWpdjnFCa2zXmG++fdm0Nahc3frFS1acRcFdH
	 Pd69eqYUp/JJ6dtCdpO00ucptKxdwpqHyNYmnSMK5sAfWRrHT1dEH+N1lJvJoJ0bPg144
	 qMh0HqCD1fad7gfBF8x8Ej92UufsnTwvtgpCsjFNEMb9I9QF9LnJ9WKEe0umxmV/bVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796395981;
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
	bh=VTouLBfiQE5VVdRQVvvy6efbMl/85quA5LaV28TrhK4=;
	b=FnckhdrlzBfvzT+/b/Py536l2kryULibiv2YN7tUSX4BqofQjstKNxsHL4uuacEhC7Xe
	 4thE5o3bfie7P/QzzFeEtRq6OSLIAX5d7c4+x4gikLWVzn4hqhFnUDbmTBp+IHcs9G4M3
	 8ifjzPgnfQhyodJz2bymuULsDgXqyuJq0SEiGeMsKyzZf4o+L0lgkjgfam1ZJuxfvhrro
	 X1bT+Ho4Ckhslbn6WmTk/Q2b43NBST/YOW5fZ+Bmn7iNvw/WknzZCqJaio2m5mrNIimt6
	 XL+MfOgo+KQrEpOZcTJLnOa2n3axIl6vMNzCNRYEk/6xjYlhmTNGm8bZ3PghyYfThbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796395981;
	bh=VTouLBfiQE5VVdRQVvvy6efbMl/85quA5LaV28TrhK4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eNbaiJVpPl3n+Lou7ov6rXzAPfvm2aXJRLx+1OmxrRVIIyX4LP/aP6FXCK3lvQo+B
	 NeQhJmvZ7aBGicrSrC644E2dU0XatKcNa88mMdeiqQnqNDdcqjTsK+y6XZPYP8Eo9j
	 LPRMDm8k9SBaS9pJBwMQeJjfLxbQ85qtd7Bh0G7UPZsVCStSKgp1bU7nwq4wRd8jpG
	 hMrzoqCjkEnk56/IbYURYg9Fe6k9+WSMrmCnY8/p0JQCHGdOEuBeNLlmL6vZ6autkV
	 q/nGtvTLgxtaL/O8VhkxjC5J1Q8Xq//ABRcl1gBfJxSonic4TQtyOTsS6UlrFh7Tti
	 pcah7m1ONzhFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08C4240DDE;
	Fri,  4 Dec 2026 14:53:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 12BC29BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:52:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ECAC681151
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:52:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p1kJwJXM2x_K for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:52:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A71F280E83
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=HdJ1Eov3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A71F280E83
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395977; x=1827931977;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=VTouLBfiQE5VVdRQVvvy6efbMl/85quA5LaV28TrhK4=;
 b=HdJ1Eov34leebPxTB5JVWeyOT4GUViQukWwWZKVcCR+Vtlp2xD7sRvCm
 aOJ3Z+2HbG1/6XF3itXwa3x6qcEVEZNYbOVsl4UQDN9kJRk+YOtz+KgNM
 Dhfuv6XCRq9jfpSd32RrES6rGPf0Xbnr9OYRCaRnB95sCWSjmCBJudKK7
 HS6vhWph9tRY2E6UZaV0s1vNRB2X8sRYyndMiTNmRszx8y+IcAam7spOn
 X8GNj/C/PYSAiq/k2ysch2WcZDKY8fZ19jp9cVuzo0IE6OZsD0WTjrMX1
 XMcuRmuRRiuP8xcgYbz8XNvw1f0pIBXHwS/z9a0mE+z6bckRKgReUu3Cq A==;
X-CSE-ConnectionGUID: a7ok4/MJQCiv9vFe9/4fEQ==
X-CSE-MsgGUID: P22wOOt0RP6hFLYg19ITZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5387913"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5387913"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:52:56 -0800
X-CSE-ConnectionGUID: 0WNcMYFiQZeV3Yz1+b/rdg==
X-CSE-MsgGUID: l7RTXNG9QVCMxj9oHOZAYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14486742"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:52:56 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:52:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:52:55 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.38) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:52:54 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS0PR11MB190939.namprd11.prod.outlook.com
 (2603:10b6:8:4ea::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:52:52 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:52:52 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: "matt@boondocker.io" <matt@boondocker.io>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v2] i40e: stop XSK queue pairs in VSI shutdown order
Thread-Topic: [PATCH net v2] i40e: stop XSK queue pairs in VSI shutdown order
Thread-Index: AQHdg3lHPCxIeHN4gUGz93suTH2qFrdM9zYQ
Date: Fri, 4 Dec 2026 14:52:52 +0000
Message-ID: <CH3PR11MB566895E3EFF5EB43C5D0D2051DE54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261203-b4-i40e-xsk-queue-order-v2-1-e14b712d5fc2@boondocker.io>
In-Reply-To: <20261203-b4-i40e-xsk-queue-order-v2-1-e14b712d5fc2@boondocker.io>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS0PR11MB190939:EE_
x-ms-office365-filtering-correlation-id: b96c7057-ced1-42cf-6c12-08df521645bc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|11063799006|6133799003|261009223027099003|921020|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: iCno5FfEwCBGBUdVF1rpDF/vVRake+qSbDB8a8Is964k9Aew8cpDsyJv7QWPEwNHzlGv/tkGZPOt6hEe/Sljq3ZqBb6BfL7wy7VJIEqIN2RHSweEuXeZI9CJmoFtU6MpqmP1U9MfSJ7pM/CMdHt6iJ9XrfVvrV0VhjXI2NaeS35ZBVgVhDMjy1hR3SydHbh7c0n4mD5UapflVyaFVWGJKHe6Cn84bDetTi6+qzzu9Tb0XBFAN6EGlG4mC5kgZkVUG7OmxyDm1PJ1wucS6E9wAjjrkwEWa+UegqX6yf28XpTP9IWQ8Le7yqhO58FKuw46gHIvJDTWekSbT7+JHK+kQ5PhTGr780ra5fsOvf8G3DS25J2i0fCEXcbIcJrUfMIzd8tdK+bpuoTvZOFPCCnWcDul0Q0oAe+OCQ1q2eCqJjQ1cxnU07uooCpqogV0zBz1Qb3OCOfPPDc5GA6UVfRdPPIHtT3Lud/4fDu4w/TJA1p1iaDHNdkRRXqhv134PjvmKRy9yEQA2pIWvFmnalDhG+vmWdij4/Tw7UV1TP44VnlMRu3lG2r+NnAlwWCLcjzHffEYNPA6eUtRSbYTqV8Y7xWWM9jagUAeflUdLSFPPq9iL92BpafxaH1kLWGaf0NiK8+MRn8WSlS09yQJFzbRWplfZxWrxqlZenWOFNgzvqsPed0WaVNFURvzvTsXlyso
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YlRCZllybjE0RVZTM3M5SjdCcHJpTyt4MDROS0ZEaWdtdGY4c3hVNWUzM1R4?=
 =?utf-8?B?WjFsSFhqbmV4ckQ4dlBrWmpyRDl4SHhPaFUzTUVyajRvbXBLcUI0SnltOG5G?=
 =?utf-8?B?ZDZQTSt0VUZGdkNwUTRPMVUyNlY3bUhDZEw5bG1QcEJ6RHpYV1lXblVSSjJ1?=
 =?utf-8?B?dDJWd21XajVoQW13MzVTd29CUEh5OXhNekovN1BsNUNHUlNPWDZSbXl6VUNU?=
 =?utf-8?B?T0xMWnFYNW9sVmt5N1JrRlVXR01URmZSc25DWTBDdDNtaVFsalh0RDg0L1d0?=
 =?utf-8?B?VnZzeEwwS3dOVmxVQkN1T1lkc2N4R2R1Q1pMMGpFczZoUVR0QjF4SjJwVVFS?=
 =?utf-8?B?MUxPUWNvRVpOUmxGaXNoaTAxNzl4cjhkKzI1M2FNZVp6bFNXVTJSSTh2T1R2?=
 =?utf-8?B?WStsR2xHYk1kS3YrOHUyVFB5bHNLcVNadDUyQkNZbURlOW9JZEJWRHlwZ3NC?=
 =?utf-8?B?UUF1MzhySU9uOTA2T2kyUXNPQmFvYmJ5QTJCU3A1US8wUllobmZRVmpIb0NO?=
 =?utf-8?B?Q2xTMmk2K0swRUxlOUxDT1ZyTzh6L0laSVIvS1dsQzIxY2tBYkVyYnd2RnRD?=
 =?utf-8?B?VUpmTjF4Ly93b0IwVTJOa0ZHSjJPZUFwZWNmbHJ3ZmtzTzNJQ3lSa04xcUFz?=
 =?utf-8?B?VmlhZTRKRE5nL2tWSk0yMGZURjJXT05jNWJhQU8ydlF2cEYvV0ZDbWFPa2dD?=
 =?utf-8?B?SUZoUzh3bVJtNk9mOEFSa2p3TXNzRGRqeUM3b0VJKzhQVzMvNXJiSDJ3QmZ3?=
 =?utf-8?B?Q21mU2RlWC9xYk1MZlBpOVl2VGRtYW5id2ovR1hiclpyVGJFaTdxMHZ2MnFX?=
 =?utf-8?B?K2haaEk3MmEwcmgyVTYvYkpLQ05ybm5YTElGQUsrUUxzck1JZWFQdmJ3Y2l0?=
 =?utf-8?B?c2U1aUFWQTNKRXdDYnlOT21WOUxTYkZmcmUyUUQ1WjF3QlJmWGo2RGhpSW5S?=
 =?utf-8?B?aGNUMXFONFZaby84Y1llNGI2MU1kaStyTDRFRnVZdGxHTld2R0lJMTB1RUtI?=
 =?utf-8?B?eTlkTHZGV1dwdTFXaEUzaE9CRFBtVWpET1p0Q0g1QVd0bUN3T3pERGtCYTR6?=
 =?utf-8?B?dzdCcC81bGYxNnJraEpIUW9wSUl1SXF3azcvRTRpUW4wSjY5d1FJR0VtWHRo?=
 =?utf-8?B?Yjc4SklBYzVTeVJvYUtCVy96QjdGaWRFL3F6Yk8wSmNGVWtmR0NiNExOc3dF?=
 =?utf-8?B?Kzc4a0hTQ2c0OVhlUFNaV3l4aXp3NUsxbS9pZjBMRHdiNnBDcnRYZjZpNUNR?=
 =?utf-8?B?WXVNV2owdENtWTcvdFMyakpLVm9RU0QvTU9jSzZBTFkvbEx0Qmc4dG5ReWt4?=
 =?utf-8?B?b3doMXVXM0R4NTVhN2VZSmpuRHI5bjJnaTlMM05leFQ1TFdiWEdxKzNueXJu?=
 =?utf-8?B?d1ZKUDYvdWFPL2h2a1B6ejhVQ1JVQUUwUTd4UklHV1ZwQm1zMjVVaDFnWUZu?=
 =?utf-8?B?YUtxNXgyYmxFMEFPaHNaSml6MDlyeVdiTThlYnFMSVZ6RmM5Y0tJbHdGTVpw?=
 =?utf-8?B?ZjQ0OTEwV0ZmTitEdWszV3ZpVndrbEp6a29MYlFnT2g0SmZvR3Jid0N5dzEx?=
 =?utf-8?B?OTRNQjdUQkluYjFTMFFwK01NZ255a2xPbGpIV0pONXVxdWtSZWsrZXJzaEIv?=
 =?utf-8?B?NmNLV0pKYjZ4Z3JpUmU3blNBRXZTK3VOLzZhTW9VM1doT3ZxSDhLd1ZmdnN2?=
 =?utf-8?B?ZGsvN1o4L2lFVlBRSHQzeFo3YXpqb1pZQVRGbklibjFER1J0L1k5Vm9PTUpy?=
 =?utf-8?B?b2I4YUcvZTJreWwxYXhhajZJdVVFQzd5TEI3S3lNcTY1N2RsdzRhckE5Umd6?=
 =?utf-8?B?bnRqVlpFU2Rqc09UYkRQaDNHNzE3T3l2K0FCOWlpZFN6ek1aTEdJRUFmeXYx?=
 =?utf-8?B?VHJRYkJGTFQzL2x6NjlBVzYvS3dCNzd4MWhtVnB4RHRFOVM0MCtsZUJDbUN5?=
 =?utf-8?B?cDRUbkQzNlVpaXBBNVp0Si9HTjhSSE5xUXlCejNsMEs5MUpBUWU1RVF4VldJ?=
 =?utf-8?B?MUZ3V29Ga0pleFpiN0dpejh0cGNwNW9uSHlpeW4yR043WEd1OGg0eHFjOUNt?=
 =?utf-8?B?T0gxSm5GSEFiamlLRHF6TVgrTzArR01UWkRwZCtzRkNJbm5mVVpPWC9UNXJI?=
 =?utf-8?B?QUtjZWw2cEUzL0Y4L2NURDMxMlNFdUhkYTcrd3hHdm5ITXZyaVY3VjZsQXYr?=
 =?utf-8?B?a1pQYWlnNDFKOGszcS9kZ0VFTXZELzkxVkliM3JVOEpOamZIemxPTTdLUTZP?=
 =?utf-8?B?cHpUWGF0eVJ3dmVYT2J3TTA2UUZzTVpabjlaR3ROenVuS004MlhVb0V3UDQ5?=
 =?utf-8?B?Y0lMbnZ0Q1NGV0dRRklhNHltSHN5dCtmSWlyM3h2elV1SlBYZnBxZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gS7DG/vMJLMwYiJ3yBOh9mwUChIcZbbv3W9mVDGlukylUiDgXqmKNSbQrWNYOr8W4ZQnh1p9dV6Q+F3h1lh8VRlrWAIkMq2sE9rVmbE6ihw5o0xX7uotdCOs9N8jtD7ZNSP/ibvtGbIEEvxZuBCKtFJrDi4qNpx874nqXvF6TDNfu9/XiJmh30iVa2pjYFptoCcYZeNniShcKbyXQDL66ZzN+HKQY6NWI5dqB+QLpS9Lu7RzenpAfEiivANOjedaV/CXoQRzIyjhK+1TwqSUfqArtKeLnRLjKBsMbzZh5dwGUn7+Q+vtd93AkdLnjfbjlEAmQA8TaojYn1mtodHfNQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b96c7057-ced1-42cf-6c12-08df521645bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:52:52.2421 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3vPVe/O7S5IgzdYDLfAqQnP6n+pLN7Bxz02o5VtD9qmruZ5MGpBuyMR8TMJCEE430ZS8YhKifZFrgE41cs1NHp2wkog/MO1ti8zGcGMdQ1w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB190939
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTWF0dCBUaG9tcHNvbiB2
aWEgQjQgUmVsYXkgPGRldm51bGwrbWF0dC5ib29uZG9ja2VyLmlvQGtlcm5lbC5vcmc+DQo+IFNl
bnQ6IFRodXJzZGF5LCBEZWNlbWJlciAzLCAyMDI2IDExOjUzIFBNDQo+IFRvOiBOZ3V5ZW4sIEFu
dGhvbnkgTCA8YW50aG9ueS5sLm5ndXllbkBpbnRlbC5jb20+OyBLaXRzemVsLCBQcnplbXlzbGF3
DQo+IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPjsgQW5kcmV3IEx1bm4gPGFuZHJldytu
ZXRkZXZAbHVubi5jaD47DQo+IERhdmlkIFMuIE1pbGxlciA8ZGF2ZW1AZGF2ZW1sb2Z0Lm5ldD47
IEVyaWMgRHVtYXpldA0KPiA8ZWR1bWF6ZXRAa2VybmVsLm9yZz47IEpha3ViIEtpY2luc2tpIDxr
dWJhQGtlcm5lbC5vcmc+OyBQYW9sbyBBYmVuaQ0KPiA8cGFiZW5pQHJlZGhhdC5jb20+OyBBbGV4
ZWkgU3Rhcm92b2l0b3YgPGFzdEBrZXJuZWwub3JnPjsgRGFuaWVsDQo+IEJvcmttYW5uIDxkYW5p
ZWxAaW9nZWFyYm94Lm5ldD47IEplc3BlciBEYW5nYWFyZCBCcm91ZXINCj4gPGhhd2tAa2VybmVs
Lm9yZz47IEpvaG4gRmFzdGFiZW5kIDxqb2huLmZhc3RhYmVuZEBnbWFpbC5jb20+OyBTdGFuaXNs
YXYNCj4gRm9taWNoZXYgPHNkZkBmb21pY2hldi5tZT4NCj4gQ2M6IGludGVsLXdpcmVkLWxhbkBs
aXN0cy5vc3Vvc2wub3JnOyBuZXRkZXZAdmdlci5rZXJuZWwub3JnOw0KPiBicGZAdmdlci5rZXJu
ZWwub3JnOyBzdGFibGVAdmdlci5rZXJuZWwub3JnOyBNYXR0IFRob21wc29uDQo+IDxtYXR0QGJv
b25kb2NrZXIuaW8+DQo+IFN1YmplY3Q6IFtQQVRDSCBuZXQgdjJdIGk0MGU6IHN0b3AgWFNLIHF1
ZXVlIHBhaXJzIGluIFZTSSBzaHV0ZG93biBvcmRlcg0KPiANCj4gRnJvbTogTWF0dCBUaG9tcHNv
biA8bWF0dEBib29uZG9ja2VyLmlvPg0KPiANCj4gQW4gQUZfWERQIHplcm8tY29weSBwb29sIHRy
YW5zaXRpb24gb24gYW4gYWN0aXZlIFg3MTAgY2FuIHRpbWUgb3V0DQo+IGRpc2FibGluZyB0aGUg
cmVndWxhciBUeCByaW5nLiBXaXRoIDEyIGNvbWJpbmVkIHF1ZXVlcyBhbmQgc2ltdWx0YW5lb3Vz
DQo+IDIwNDgtZnJhbWUgYnVyc3RzIG9uIHF1ZXVlcyAwIGFuZCAxMSwgdGhlIG9yaWdpbmFsIGRy
aXZlciByZXBvcnRlZCAiVlNJDQo+IHNlaWQgMzkwIFR4IHJpbmcgMTEgZGlzYWJsZSB0aW1lb3V0
IiBhbmQgbmV0d29ya2luZyBzdG9wcGVkIHJlc3BvbmRpbmcuDQo+IA0KPiBUaGUgcXVldWUtcGFp
ciBwYXRoIGRpc2FibGVzIFR4IGJlZm9yZSBSeC4gVGhlIHdob2xlLVZTSSBzaHV0ZG93biBwYXRo
DQo+IGZpcnN0IGFubm91bmNlcyB0aGUgVHggZGlzYWJsZSB0byBmaXJtd2FyZSwgZGlzYWJsZXMg
UngsIHdhaXRzIGZvciB0aGUNCj4gUnggZGlzYWJsZSBlcnJhdHVtLCBhbmQgdGhlbiBkaXNhYmxl
cyBib3RoIHJlZ3VsYXIgYW5kIFhEUCBUeCBxdWV1ZXMuDQo+IFVzZSB0aGF0IHNlcXVlbmNlIGZv
ciBhIHNpbmdsZSBxdWV1ZSBwYWlyIGFzIHdlbGwuIEJyaW5nIFJ4IHVwIGJlZm9yZSBUeA0KPiBv
biBlbmFibGUsIG1hdGNoaW5nIHRoZSB3aG9sZS1WU0kgc3RhcnQgcGF0aC4NCj4gDQo+IFRoZSBU
eCBxdWV1ZSBkaXNhYmxlIHJlcXVlc3QgaXMgYXN5bmNocm9ub3VzLiBUaGUgWDcxMCBsZWF2ZXMg
UUVOQV9TVEFUDQo+IHNldCB1bnRpbCBhIGRpc2FibGUgbWFya2VyIGhhcyB0cmF2ZXJzZWQgdGhl
IFR4IHBpcGUsIGluY2x1ZGluZyB3aGVuIHRoZQ0KPiBkZXNjcmlwdG9yIHJpbmcgaXMgZW1wdHku
IFRoZSBvcmlnaW5hbCB0ZW4gMTAtMjAgdXMgc2xlZXBzIGNhbiByZXBvcnQNCj4gZmFpbHVyZSB3
aGlsZSBRRU5BX1JFUSBpcyBjbGVhciBhbmQgUUVOQV9TVEFUIGlzIHN0aWxsIHNldDsgaW4gdGhl
IHRlc3QNCj4gdGhlIHN0YXR1cyB0aGVuIGNsZWFyZWQgd2l0aGluIG1pbGxpc2Vjb25kcy4gUG9s
bCB0aGUgc3RhdHVzIHdpdGggYW4NCj4gZWxhcHNlZC10aW1lIGRlYWRsaW5lIGJlZm9yZSBjbGVh
bmluZyB0aGUgcmluZ3MgYW5kIHJlbGVhc2luZyB0aGUgQUZfWERQDQo+IHBvb2wuIFRoZSBkZWFk
bGluZSBjb3ZlcnMgdGhlIG9ic2VydmVkIG11bHRpLW1pbGxpc2Vjb25kIHRyYW5zaXRpb25zDQo+
IHdpdGhvdXQgdXNpbmcgYSBmaXhlZCByZXRyeSBjb3VudC4NCj4gDQo+IFdpdGggdGhpcyBjaGFu
Z2UsIDEsMDAwIEFGX1hEUCBzZXR1cC90ZWFyZG93biBjeWNsZXMgYXQgMTIgcXVldWVzDQo+IGNv
bXBsZXRlZCAyLDA0OCBUeCBkZXNjcmlwdG9ycyBwZXIgY3ljbGUgb24gZWFjaCBvZiBxdWV1ZXMg
MCBhbmQgMTEuDQo+IEFub3RoZXIgMzEwIGN5Y2xlcyBjbG9zZWQgdGhlIHNvY2tldHMgd2l0aCAy
LDA0OCBUeCBkZXNjcmlwdG9ycyBwZXINCj4gcXVldWUgc3RpbGwgdW5jb21wbGV0ZWQuIE5laXRo
ZXIgdGVzdCBwcm9kdWNlZCBhIGRpc2FibGUgdGltZW91dCBvcg0KPiBBRl9YRFAgdGVhcmRvd24g
d2FybmluZy4NCj4gDQo+IEZpeGVzOiAxMjNjZWNkNDI3YjYgKCJpNDBlOiBhZGRlZCBxdWV1ZSBw
YWlyIGRpc2FibGUvZW5hYmxlIGZ1bmN0aW9ucyIpDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwu
b3JnDQo+IFNpZ25lZC1vZmYtYnk6IE1hdHQgVGhvbXBzb24gPG1hdHRAYm9vbmRvY2tlci5pbz4N
Cj4gLS0tDQo+IENoYW5nZXMgaW4gdjI6DQo+IC0gU2hhcmUgdGhlIHBlci1xdWV1ZSBkaXNhYmxl
IHdhaXQgd2l0aCB0aGUgZnVsbC1WU0kgcGF0aCwgYXMgcmVxdWVzdGVkDQo+IGJ5IE1hY2llaiBG
aWphbGtvd3NraS4NCj4gLSBPcmRlciB0aGUgbmV3IGxvY2FsIGRlY2xhcmF0aW9ucyBpbiByZXZl
cnNlIENocmlzdG1hcyB0cmVlIHN0eWxlLg0KPiAtIFdhaXQgZm9yIFR4IFFFTkFfU1RBVCB3aXRo
IGEgdGltZS1iYXNlZCBkZWFkbGluZSBzbyB0aGUgaGFyZHdhcmUNCj4gZGlzYWJsZSBtYXJrZXIg
Y2FuIGRyYWluIGJlZm9yZSBBRl9YRFAgYnVmZmVycyBhcmUgcmVsZWFzZWQuDQo+IC0gUmV0YWlu
IHRoZSB2MSBxdWV1ZSBzaHV0ZG93biBhbmQgc3RhcnR1cCBvcmRlcmluZyBjaGFuZ2VzLg0KPiAt
IExpbmsgdG8gdjE6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTIwMi1iNC1pNDBlLXhz
ay1xdWV1ZS1vcmRlci0NCj4gdjEtMS03MzdjZmI1YTAxNDZAYm9vbmRvY2tlci5pbw0KPiANCj4g
VG86IFRvbnkgTmd1eWVuIDxhbnRob255Lmwubmd1eWVuQGludGVsLmNvbT4NCj4gVG86IFByemVt
ZWsgS2l0c3plbCA8cHJ6ZW15c2xhdy5raXRzemVsQGludGVsLmNvbT4NCj4gVG86IEFuZHJldyBM
dW5uIDxhbmRyZXcrbmV0ZGV2QGx1bm4uY2g+DQo+IFRvOiAiRGF2aWQgUy4gTWlsbGVyIiA8ZGF2
ZW1AZGF2ZW1sb2Z0Lm5ldD4NCj4gVG86IEVyaWMgRHVtYXpldCA8ZWR1bWF6ZXRAa2VybmVsLm9y
Zz4NCj4gVG86IEpha3ViIEtpY2luc2tpIDxrdWJhQGtlcm5lbC5vcmc+DQo+IFRvOiBQYW9sbyBB
YmVuaSA8cGFiZW5pQHJlZGhhdC5jb20+DQo+IFRvOiBBbGV4ZWkgU3Rhcm92b2l0b3YgPGFzdEBr
ZXJuZWwub3JnPg0KPiBUbzogRGFuaWVsIEJvcmttYW5uIDxkYW5pZWxAaW9nZWFyYm94Lm5ldD4N
Cj4gVG86IEplc3BlciBEYW5nYWFyZCBCcm91ZXIgPGhhd2tAa2VybmVsLm9yZz4NCj4gVG86IEpv
aG4gRmFzdGFiZW5kIDxqb2huLmZhc3RhYmVuZEBnbWFpbC5jb20+DQo+IFRvOiBTdGFuaXNsYXYg
Rm9taWNoZXYgPHNkZkBmb21pY2hldi5tZT4NCj4gQ2M6IGludGVsLXdpcmVkLWxhbkBsaXN0cy5v
c3Vvc2wub3JnDQo+IENjOiBuZXRkZXZAdmdlci5rZXJuZWwub3JnDQo+IENjOiBicGZAdmdlci5r
ZXJuZWwub3JnDQo+IC0tLQ0KPiAgZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaTQwZS9pNDBl
X21haW4uYyB8IDE0OCArKysrKysrKysrKysrKy0tLS0tLS0NCj4gLS0tLS0tLQ0KPiAgMSBmaWxl
IGNoYW5nZWQsIDcyIGluc2VydGlvbnMoKyksIDc2IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2k0MGUvaTQwZV9tYWluLmMNCj4gYi9k
cml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pNDBlL2k0MGVfbWFpbi5jDQo+IGluZGV4IGFiYmM3
MWU4MS4uNTU1ZWFjMDdlIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRl
bC9pNDBlL2k0MGVfbWFpbi5jDQo+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2k0
MGUvaTQwZV9tYWluLmMNCj4gQEAgLTcsNiArNyw3IEBADQo+ICAjaW5jbHVkZSA8bGludXgvbmV0
L2ludGVsL2xpYmllL3J4Lmg+DQo+ICAjaW5jbHVkZSA8bGludXgvaWZfYnJpZGdlLmg+DQo+ICAj
aW5jbHVkZSA8bGludXgvaWZfbWFjdmxhbi5oPg0KPiArI2luY2x1ZGUgPGxpbnV4L2lvcG9sbC5o
Pg0KPiAgI2luY2x1ZGUgPGxpbnV4L21vZHVsZS5oPg0KPiAgI2luY2x1ZGUgPG5ldC9wa3RfY2xz
Lmg+DQo+ICAjaW5jbHVkZSA8bmV0L3hkcF9zb2NrX2Rydi5oPg0KPiBAQCAtNDY2MCw2ICs0NjYx
LDggQEAgc3RhdGljIHZvaWQgaTQwZV9uZXRwb2xsKHN0cnVjdCBuZXRfZGV2aWNlDQo+ICpuZXRk
ZXYpICAjZW5kaWYNCj4gDQo+ICAjZGVmaW5lIEk0MEVfUVRYX0VOQV9XQUlUX0NPVU5UIDUwDQo+
ICsjZGVmaW5lIEk0MEVfVFhRX0VOQUJMRV9USU1FT1VUX1VTIDEwMDAgI2RlZmluZQ0KPiArSTQw
RV9UWFFfRElTQUJMRV9USU1FT1VUX1VTIDIwMDAwDQo+IA0KPiAgLyoqDQo+ICAgKiBpNDBlX3Bm
X3R4cV93YWl0IC0gV2FpdCBmb3IgYSBQRidzIFR4IHF1ZXVlIHRvIGJlIGVuYWJsZWQgb3INCj4g
ZGlzYWJsZWQgQEAgLTQ2NzQsMjAgKzQ2NzcsMTYgQEAgc3RhdGljIHZvaWQgaTQwZV9uZXRwb2xs
KHN0cnVjdA0KPiBuZXRfZGV2aWNlICpuZXRkZXYpDQo+ICAgKiovDQo+ICBzdGF0aWMgaW50IGk0
MGVfcGZfdHhxX3dhaXQoc3RydWN0IGk0MGVfcGYgKnBmLCBpbnQgcGZfcSwgYm9vbCBlbmFibGUp
DQo+IHsNCj4gLQlpbnQgaTsNCj4gIAl1MzIgdHhfcmVnOw0KPiANCj4gLQlmb3IgKGkgPSAwOyBp
IDwgSTQwRV9RVUVVRV9XQUlUX1JFVFJZX0xJTUlUOyBpKyspIHsNCj4gLQkJdHhfcmVnID0gcmQz
MigmcGYtPmh3LCBJNDBFX1FUWF9FTkEocGZfcSkpOw0KPiAtCQlpZiAoZW5hYmxlID09ICEhKHR4
X3JlZyAmIEk0MEVfUVRYX0VOQV9RRU5BX1NUQVRfTUFTSykpDQo+IC0JCQlicmVhazsNCj4gLQ0K
PiAtCQl1c2xlZXBfcmFuZ2UoMTAsIDIwKTsNCj4gLQl9DQo+IC0JaWYgKGkgPj0gSTQwRV9RVUVV
RV9XQUlUX1JFVFJZX0xJTUlUKQ0KPiAtCQlyZXR1cm4gLUVUSU1FRE9VVDsNCj4gLQ0KPiAtCXJl
dHVybiAwOw0KPiArCS8qIFFFTkFfU1RBVCBzdGF5cyBzZXQgdW50aWwgdGhlIGRpc2FibGUgbWFy
a2VyIGxlYXZlcyB0aGUgVHgNCj4gcGlwZS4NCj4gKwkgKiBUaGUgcGlwZSBjYW4gdGFrZSBtaWxs
aXNlY29uZHMgdG8gZHJhaW4gZXZlbiB3aGVuIHRoZSByaW5nIGlzDQo+IGVtcHR5Lg0KPiArCSAq
Lw0KPiArCXJldHVybiByZWFkX3BvbGxfdGltZW91dChyZDMyLCB0eF9yZWcsDQo+ICsJCQkJIGVu
YWJsZSA9PSAhISh0eF9yZWcgJg0KPiBJNDBFX1FUWF9FTkFfUUVOQV9TVEFUX01BU0spLA0KPiAr
CQkJCSAyMDAsIGVuYWJsZSA/IEk0MEVfVFhRX0VOQUJMRV9USU1FT1VUX1VTIDoNCj4gKwkJCQkg
STQwRV9UWFFfRElTQUJMRV9USU1FT1VUX1VTLCBmYWxzZSwgJnBmLQ0KPiA+aHcsDQo+ICsJCQkJ
IEk0MEVfUVRYX0VOQShwZl9xKSk7DQo+ICB9DQo+IA0KPiAgLyoqDQo+IEBAIC01MjkzLDYgKzUy
OTIsMzkgQEAgc3RhdGljIHZvaWQgaTQwZV9wZl91bnF1aWVzY2VfYWxsX3ZzaShzdHJ1Y3QNCj4g
aTQwZV9wZiAqcGYpDQo+ICAJCWk0MGVfdW5xdWllc2NlX3ZzaSh2c2kpOw0KPiAgfQ0KPiANCg0K
Li4uDQoNCj4gIH0NCj4gDQo+ICAvKioNCj4gDQo+IC0tLQ0KPiBiYXNlLWNvbW1pdDogYzFjMzkx
MzdkY2MzMTM0MDEwNTY2ZmYyOWE4MWM5MzEyNGVmYTUzOQ0KPiBjaGFuZ2UtaWQ6IDIwMjYxMjAy
LWI0LWk0MGUteHNrLXF1ZXVlLW9yZGVyLTAxMDMwMjMyMDdhMg0KPiANCj4gQmVzdCByZWdhcmRz
LA0KPiAtLQ0KPiBNYXR0IFRob21wc29uIDxtYXR0QGJvb25kb2NrZXIuaW8+DQo+IA0KDQpSZXZp
ZXdlZC1ieTogQWxla3NhbmRyIExva3Rpb25vdiA8YWxla3NhbmRyLmxva3Rpb25vdkBpbnRlbC5j
b20+DQo=
