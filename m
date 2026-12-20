Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EF2606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 10:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tS24imbZ;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CWVL1t0i
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83AEB40AE5;
	Sun, 20 Dec 2026 10:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3kScCMJkXhII; Sun, 20 Dec 2026 10:11:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9099140AC6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797761497;
	b=HgGGgV8VXv6CfaI2PRyLaxnDuc1V0t1BQSbIgqS1GckRHF4iZjRxy7pK40PGC7B7rH6U
	 aREF5pLLdadKjKLHQPXEw2orQKYN6NZCfn8EGhvG8tqj3aufTDNyhib28QW7+4t9V/vKz
	 9ROb5ul9PXijdTfZa2tzuCIV3WMUeekF99Tf7zBUVexfhNoGG9/WkjntFy5jvNThzxg1j
	 nbuaOvy3Aa5DVJmslDEsZix/z9mnN0A9NqeG+GyUy3YlzL1dHfBNOKxfVi/0PATBZwkVE
	 /e+Ne2+r75NbVBpIlaTpU8GfJQwae5TRVss0CMxxi15oh9AIfzlyeHWbzGFTFMg4BFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761497;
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
	bh=+/BQvop9ijX5X/1hHA3Y3a9lbvokhPx6uDjSWtSOZLM=;
	b=Y6+Jf2A+j768nu4+0cZlIpKHzjN5nHEIAW/cQkpaKTbYV4xvkHE6e92bkjO6gNBXhUsZ
	 z3LIcVjynzhi5B3YlGznf8wc7uXxPo1/6pDABPIrxMUi0uD5w4rfDxSHKK4baA8t/9Lr+
	 DqJoeil7nzVTQXkpBXe9KdlG+c6KYpbPUuxr3RK2T6BiVM6582Mm56rv78YNz9E5YJSED
	 hMLn33al4kWtr6bwTHDmPcvVlv4cGU144Yh4vOc9DPrao2fJoG7fx0oL6wEN1XtNxcM9Y
	 bvLtEpzB7fClGm1RkRwlDTex9TY/LVIW+mil+nJyXzeoTPOaMKkpthE78/8uprz2G/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797761497;
	bh=+/BQvop9ijX5X/1hHA3Y3a9lbvokhPx6uDjSWtSOZLM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tS24imbZSofnKDtMhDRb9XynB1NjcCd94xWxLK5OowKzWTwOzEfm0mO9+TrrAc99L
	 IvWqPsYQnEN9HPfrkXiRvyEMdwUGjaXfyjIKA3IEI/M4hyBAD0H7j+03b4QnvMLurU
	 2WvEWeOZgE+6JlyS+Ze1YHvMXXbDhYmf+1Dh9oTMmdw8fktqEDG16/zyoDPZKWCeOt
	 QPUwQm/3lqm5+hHWUcRlAgik+NBimAWsRA44JqalqGqis6aVEYoTsjg23RgF94VFD0
	 OohitwwsJfBDzTO6icCoZVWJacGu1rjXq4SMxwCrW8u/7mSYxm3H4DmtkG/51LDI7H
	 RNrxcGj/G4Z5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9099140AC6;
	Sun, 20 Dec 2026 10:11:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2700130A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 10:11:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0A3C980E8C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 10:11:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3f8ylnD0Ka7j for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 10:11:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A6E1980E78
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=CWVL1t0i
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A6E1980E78
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 10:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797761494; x=1829297494;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+/BQvop9ijX5X/1hHA3Y3a9lbvokhPx6uDjSWtSOZLM=;
 b=CWVL1t0ijSc2uCjXIbAH9Vvq6wWTeF+eGOPL67eULQjaEM8LcA6zem2s
 PY0HMrQURXdYyJn4tD49cmjdyrxq/JFKEbNqrr6uAVc+gyjtHTIpRvYsW
 9iPILFuh5QxVIQ3rRtZPcBrtUuYnUKRg9mCyvkhKknXYQWUVII9pcfVjL
 VGDAr6gmKnE1iTBeF1hnmR/o3BE4wB8q5O2xMMakXhco0CciYGHsGtLpB
 eY4/OEzd8D/w7/413m8BGqSIvXDRvSuNw8zDJLaLMA0B6FX53ygIl5QMn
 +iw3gozf3qNCz55qq4ALJ8kFuLVKFYoNVgI1AD8kbigJyD1gHdJoTH8E4 Q==;
X-CSE-ConnectionGUID: E72gkZHBQc2rjphRuoLDFQ==
X-CSE-MsgGUID: PTpe3cZgS5mGhbHvz3tKcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6755729"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6755729"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 02:11:31 -0800
X-CSE-ConnectionGUID: xambafdURNuyKuddMyoU7A==
X-CSE-MsgGUID: 0fnqt2miQOmjwdbX+RNDbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; d="scan'208";a="19173515"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 02:11:32 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 02:11:30 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 02:11:30 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 02:11:29 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by MW5PR11MB5932.namprd11.prod.outlook.com (2603:10b6:303:1a2::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 10:11:26 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.005; Sun, 20 Dec 2026
 10:11:26 +0000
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
Thread-Index: AQHdj09NH8ubEbVay0WGLVenakFKXrdkQW+AgAF0AVA=
Date: Sun, 20 Dec 2026 10:11:26 +0000
Message-ID: <SA1PR11MB661319739B937FA03773A914845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-4-konstantin.ilichev@intel.com>
 <e77687bc-f333-4342-b85c-39e63071d8f3@linux.dev>
In-Reply-To: <e77687bc-f333-4342-b85c-39e63071d8f3@linux.dev>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|MW5PR11MB5932:EE_
x-ms-office365-filtering-correlation-id: ad094f91-e25e-42dd-2756-08df5e819ba7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: CchpaQhLygVh0s0alczePfyYcvCXYcZdbgpcX8h1U47YdlkCfNofkheqQVlWXfwBNu55Thk/xq7lmmmew7X6USTP7h0tlmWOp9ndxI9F7zx2yXuPBIGMzGusae+IwVnCyvWHrlD/xrvjxw0+MFSNvHXGV2SK5St9pYdlrR1/cm3NjZnOZr9DmD6DanWrWay9zvjBP7pB7CukTCr22D7fiMMhiY8ObpuEtXv7oplXeoqXSSfmn/lfB014aKMp1GtSpiP/ws6m6wijw+MQWD3SFRQ95rQOwLTMgH7BRybGDF+ox7R9pTfLeovCfWdzEq/y/DrogCSQLrluyepjuQigO3rdlC8F+iQnG8+vaxPWgOg88WW455qlvrM0CgHhXJ8BZZCtj7C61epS+adZKEEa/6b+YO2aerL6LtWuw+uxxNfkGaWtdgssEQUGoIhqyW4W475UOyHltZRpA9ATmgAVjmNATZV7rgkut6iyi5nI/SJnwQN3rlKC4YX0yvStzLEwr5j0GEleosg3shUAIt8Evq3TXrzA/2iGs72PMkCSnGQ/d/GS9LIGpq93zbDQeB1ezJ7OSqZryOIVeKHQcSrUcIrgIQ1aIiuez1Aw5AvaLmDfS73oylNhj1+JB/rXySdVHWJLGkoQStrCtwOV9xVOPozO26z/QIK+vhninDRrweVZ8DAwBgqfK/5EJtf9dvyg4TQJDFcQBcVN2b2V+mjnwnW5LMW0Rz7CO4Sw0nV6I8I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S3Fvamhhd2Q1QXVSRzlpeFVjZXdQWGFSNXM1N095M1RFUUx5dlF4bkxKYzFX?=
 =?utf-8?B?Q2cxS0NjYWJPTzdXSHU1SWlmOGx2WWlXWDROQlVmOU5SODg0WG5JbGtPZURN?=
 =?utf-8?B?WWFDcWFLZUZoaGJPNVJzd1dJOEpJSXoyL1V2ajRSaUk0cWIyM2hlbTNtQllX?=
 =?utf-8?B?WW5odFBHd3hReDlVejJKbjgzOG94dVhnUjc5bHZ4OFRXZkJBejlZci82bXhX?=
 =?utf-8?B?WnZMZ0c0TTY5RXVvN2ZGcEljZGRhLzBET3NhSkt4d1JpTkJ2MERvWDd5R0s3?=
 =?utf-8?B?Q1lEVitwKzF3Y29UYXNSSTQ1WCtDV21XSGQ5TjJOZGswd1FNMFdwek9nNmk3?=
 =?utf-8?B?aFBjZjdDd2Q1YU9JK1ZwcUd2N29KUnB1ZFJkWU9HaU1Sa1hscyt4MlpoZk5V?=
 =?utf-8?B?bVNhbmFILzJGM0E4TXEycWwvRGdxL1pBSWFUL3FHcmxZaEFMKzlPTGVHdU5m?=
 =?utf-8?B?SkpFMDd4TnVHUHJndldBZmRwWDBUdlVMdTRvOGVmZkpEYXk5OG9HeUZFVWcy?=
 =?utf-8?B?Y1N4QWEva0c3N0tyc0RsSXA2cU9vaVUyU0ZPTjRFdkxZY2gycnc3aHU5bWVz?=
 =?utf-8?B?ZFdaamN5VE5MU2FwK1ZaWWRGMFNiUkdoSU01RWRRTWYxc3czakJheVlNNDli?=
 =?utf-8?B?ay9LT1hvQ2R5ejNZRlJROXQ1dmd1MVpCQ3hDN2txR2RwaGxpUjIybWFwSUt5?=
 =?utf-8?B?UzRLRkVYZW5CeEcwcElxcmExOEZkSDlJTFFDTFlDWmgza2ZXa1JFMUNPMUNj?=
 =?utf-8?B?RG02d01BdzFmQUUveUp4TUNlSFZLaTNmWVE4VW9DelNJbFZvRTF1MmJPc1N0?=
 =?utf-8?B?VHlmdzlac3pVMENSSVB4Ky92cENUVnZRdThXUXBuSFdydi9oSkVDWFY4cFhq?=
 =?utf-8?B?TnZpcjEzTmhYdE9WWnBlL2RaSGRxRDRKSlFXMm9mUVZVVzN3aUNxUTJFWm50?=
 =?utf-8?B?QjFBZEdDS05tdk1JYTB0SmNSWnlBcU0zUnhVMEdUSnRGekVWK0xDRnRkTUox?=
 =?utf-8?B?MzJ0M2RwSEFCQzhsQ2ptUDRSNm1uOFpwT1NqdnVWSnppTk5ZemU5alBQcUNX?=
 =?utf-8?B?VEJRZ3Z0Yy85cW5MK055K3FvNkdIcDFJMW92REpjVmhDT05zOW1FQkVaU3M0?=
 =?utf-8?B?RUE3M0VQbmJCVGlHc01mSnhydDAzL3NMWG02ZWlJZlU0UGFZQml1OTdFazJo?=
 =?utf-8?B?Z0FMS3dCaHJCelZvU0xXMTc5NFpGY25WV3VsbDluM09DOThPa2NYZndYaWJz?=
 =?utf-8?B?MEZVdGpkeldvTTFsMEFZSjlkZmtpaEZQbDJ6VVhzSVJTNzJrZnk4dWRPQnIr?=
 =?utf-8?B?ckIxYTg5MXR2Um1HUEJIWFZnUGE2aEl3NUN6WlRkOVRlVU56Mld0TUxOeSt2?=
 =?utf-8?B?SkRpV0xhWW1oZWxsN0RaSkxjSGJqK05TaVI1YzBxWkVKQTFhTDZXNG9BdzFh?=
 =?utf-8?B?VDhSajNWdVRmb3dDcFlKVlVKRXdzSXVIRFlxM0llcUk3VWdBL2ZNZE1VbE5W?=
 =?utf-8?B?ZGJpM0JaUlRjaEN1TUNuaHBsdVdQQ1krbURidjNoM1lFSXREcmxPblppZU95?=
 =?utf-8?B?eVRodmZKd09rU2lzc0ZhcHNaOG02MlByTWpITmY0VVBpdmRqR1hUK1ZudTZt?=
 =?utf-8?B?dFYvRGdhUFpBK2o5Qmh4blgxS1l4R3QvVWRrN2JWaHBNdkV1VWZVd0p4VGRN?=
 =?utf-8?B?L2llSDFBRG9ZeFdybEdNMmowaldlQnFDTkU3K2hTMlpibVJSZW03cWtiemw5?=
 =?utf-8?B?K2wyVXc5YWpVVTRPOUZCUUV0ckNscnhBemVCM0poUWpTY0tpQ0V2MmFTcFE5?=
 =?utf-8?B?QWdOWmRsOEdZWERqUzE3bncyMHlMWHhWQ0FYaEhOYzRCMEtRRFR3SnltWTZI?=
 =?utf-8?B?QVExbTRBWHc2QTNQMjdHVDg2Y1d1UE5BVU5WY2Jwd0RKQVhTUzE5SWU3U21C?=
 =?utf-8?B?c21FbXBwc3BmQ3NpbmZKaU1US2Z1TGJIRGJpZXVnbEhWcjBMdUZ6Rzc5VFZ3?=
 =?utf-8?B?VWg5UXV1ajNFTmU1OWNycU5EclhuZGNlMndPUlBydURNdDBHS2NXazZaYXZo?=
 =?utf-8?B?b24yczQ2eDY5am1jRmsvRVVCSHEwL0dFNElQRmhVeTNwbnd6ODkwaGc3ZzEr?=
 =?utf-8?B?Qm44T3hpR05KUEJLd2UxV0xadnU0dEM5azYzdkhmMjR0a2lQaytzV0NBZkJv?=
 =?utf-8?B?S1pha1gzUTAzM09KTDdtTHg2RzlFZXU0N3EvRkJ0SGtrOGxLRUkrWW1VcTNR?=
 =?utf-8?B?TjRqL3BVbHI4dU5JdllJTjBTVjJ2a3pWREJ2dG5GZlU5eExXOE13SGNmRHd3?=
 =?utf-8?B?YWpSVEozNGRPYXNIblJicUszSVFTRzVtVHR0WVZuU24rMmRTdm9kZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: k1ULZHl01moT5zAxfSmzy9gTOY09YBUeGiGcYt4DuMQV5i/rSA6rjSfudXGBqaDV7WJ7xrAqKSTsEhC7RyyHdxFjLmb5Sreg5hr0WsbQGl+0+sICcvP09yT5zwKjEEK/bVLxQgzyUlEoK/CG3DocMG+BSuHXdzEFmfu11/tH4iaJD+ZWuz+yGetT63vlZlZUzUFfXVZvD+IiTSgszurS8C9Ll5uGLTxVsmSUbAY3zs9OTRtr3OUr2RFS6YsMibtBYd3E1Lwql1irsK2raOJ1iWpUMGc8Z8JIC8sD39nWKiHE/psWrtMgkLvvBPX+G/smwqXuOXXl7M6el6hdmhZLbQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad094f91-e25e-42dd-2756-08df5e819ba7
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 10:11:26.4799 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1HEhWVvVX6seNtPgyY9Qa9NrR2n6RHHJdDk8JOOsR7woVK7TqVwUyV4fKtxan74MnnDnbxU2D6FjiK9jGRBps94E1hyQT19vvBvFa6xGLls=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5932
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogVmFkaW0gRmVkb3Jlbmtv
IDx2YWRpbS5mZWRvcmVua29AbGludXguZGV2Pg0KPiBTZW50OiBTYXR1cmRheSwgRGVjZW1iZXIg
MTksIDIwMjYgMTI6NTcgUE0NCj4gVG86IElsaWNoZXYsIEtvbnN0YW50aW4gPGtvbnN0YW50aW4u
aWxpY2hldkBpbnRlbC5jb20+OyBpbnRlbC13aXJlZC0NCj4gbGFuQGxpc3RzLm9zdW9zbC5vcmcN
Cj4gQ2M6IE5ndXllbiwgQW50aG9ueSBMIDxhbnRob255Lmwubmd1eWVuQGludGVsLmNvbT47IEtp
dHN6ZWwsIFByemVteXNsYXcNCj4gPHByemVteXNsYXcua2l0c3plbEBpbnRlbC5jb20+OyBMb2Jh
a2luLCBBbGVrc2FuZGVyDQo+IDxhbGVrc2FuZGVyLmxvYmFraW5AaW50ZWwuY29tPjsgS29yYmEs
IFByemVteXNsYXcNCj4gPHByemVteXNsYXcua29yYmFAaW50ZWwuY29tPjsgTG9rdGlvbm92LCBB
bGVrc2FuZHINCj4gPGFsZWtzYW5kci5sb2t0aW9ub3ZAaW50ZWwuY29tPjsgU2FsaW4sIFNhbXVl
bCA8c2FtdWVsLnNhbGluQGludGVsLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCBpd2wtbmV0
IDMvNV0gaWRwZjogc2VyaWFsaXplIFBIQyBjYWNoZSB1cGRhdGVzIHdpdGggY2xvY2sNCj4gY2hh
bmdlcw0KPiANCj4gT24gMTkvMTIvMjAyNiAwMDoyMywgS29uc3RhbnRpbiBJbGljaGV2IHdyb3Rl
Og0KPiA+IFRoZSBQVFAgYXV4aWxpYXJ5IHdvcmtlciBjYW4gcmVhZCB0aGUgUEhDIGJlZm9yZSBh
IHNldHRpbWUgb3IgYWRqdGltZQ0KPiA+IG9wZXJhdGlvbiBhbmQgcHVibGlzaCB0aGF0IHZhbHVl
IGFmdGVyIHRoZSBvcGVyYXRpb24gaGFzIGNoYW5nZWQgdGhlDQo+ID4gY2xvY2sgYW5kIHJlZnJl
c2hlZCB0aGUgY2FjaGUuIFRoZSBvbGQgdmFsdWUgaXMgdGhlbiBwdWJsaXNoZWQgaW4gdGhlDQo+
ID4gYWRhcHRlciBjYWNoZSB3aXRoIGEgcmVjZW50IGppZmZpZXMgdmFsdWUgYW5kIHByb3BhZ2F0
ZWQgdG8gUnggcXVldWVzLg0KPiA+DQo+ID4gVHggYW5kIFJ4IHRpbWVzdGFtcCBleHRlbnNpb24g
dXNlcyB0aGUgY2FjaGVkIFBIQyB0aW1lIHRvIHJlY29uc3RydWN0DQo+ID4gNjQtYml0IHRpbWVz
dGFtcHMgZnJvbSAzMi1iaXQgaGFyZHdhcmUgdmFsdWVzLiBJZiB0aGUgY2FjaGVkIHRpbWUgaXMN
Cj4gPiBtb3JlIHRoYW4gYXBwcm94aW1hdGVseSAyLjE0NyBzZWNvbmRzIGZyb20gdGhlIGNhcHR1
cmVkIHRpbWVzdGFtcCwgdGhlDQo+ID4gZXh0ZW5zaW9uIGNhbiBzZWxlY3QgdGhlIHdyb25nIDMy
LWJpdCB3cmFwLiBUaGUgVHggZnJlc2huZXNzIGNoZWNrIGNhbg0KPiA+IGFjY2VwdCB0aGUgc3Rh
bGUgdmFsdWUgYmVjYXVzZSBpdHMgamlmZmllcyB2YWx1ZSB3YXMganVzdCB1cGRhdGVkLg0KPiA+
DQo+ID4gU2VyaWFsaXplIGNsb2NrIGNoYW5nZXMgYW5kIGNhY2hlIHVwZGF0ZXMgd2l0aCBhIG11
dGV4LCB3aGljaCBjYW4gYmUNCj4gPiBoZWxkIGFjcm9zcyBtYWlsYm94IG9wZXJhdGlvbnMuIEhv
bGQgaXQgYWNyb3NzIGJvdGggdGhlIFBIQyByZWFkIGFuZA0KPiA+IHRoZSBjYWNoZSBwdWJsaWNh
dGlvbiBzbyB0aGF0IGFuIG9sZGVyIHJlYWQgY2Fubm90IG92ZXJ3cml0ZSBhIG5ld2VyDQo+ID4g
Y2FjaGUgdXBkYXRlLiBVc2UgYSBzZXBhcmF0ZSBzcGlubG9jayB0byBwdWJsaXNoIGFuZCByZWFk
IHRoZSBUeA0KPiA+IGNhY2hlZCBQSEMgdGltZSBhbmQgamlmZmllcyBhcyBhIGNvbnNpc3RlbnQg
cGFpciB3aXRob3V0IHdhaXRpbmcgZm9yDQo+ID4gdGhlIG1haWxib3ggdW5kZXIgdGhhdCBsb2Nr
Lg0KPiA+DQo+ID4gQSBzbG93IHNldHRpbWUgb3IgYWRqdGltZSBtYWlsYm94IHRyYW5zYWN0aW9u
IGNhbiBkZWxheSB0aGUgcGVyaW9kaWMNCj4gPiByZWZyZXNoIGV2ZW4gd2hlbiBQSEMgcmVhZHMg
dXNlIE1NSU8uIFRoZSBkZXNpZ24gcmVsaWVzIG9uIHRpbWVseQ0KPiA+IGNvbnRyb2wtcGxhbmUg
cmVwbGllczogYSBwcm9sb25nZWQgc3RhbGwgY2FuIGNhdXNlIFR4IHRpbWVzdGFtcHMgdG8gYmUN
Cj4gPiBkaXNjYXJkZWQgYW5kIFJ4IHRpbWVzdGFtcHMgdG8gYmUgZXh0ZW5kZWQgZnJvbSBhIHN0
YWxlIGNhY2hlLg0KPiA+DQo+ID4gVGhpcyBkb2VzIG5vdCBzeW5jaHJvbml6ZSBwYWNrZXQgdGlt
ZXN0YW1wIGNhcHR1cmUgd2l0aCBjbG9jayBjaGFuZ2VzDQo+ID4gb3IgY2hhbmdlIHRoZSBoYW5k
bGluZyBvZiBzbG93IG9yIGZhaWxlZCBQSEMgcmVhZHMgb3IgbG9ja2xlc3MNCj4gPiBwZXItcXVl
dWUgUnggY2FjaGUgYWNjZXNzLg0KPiA+DQo+ID4gVGhlIGlzc3VlIHdhcyBpZGVudGlmaWVkIGJ5
IEdpdEh1YiBDb3BpbG90IHRocm91Z2ggQUktYXNzaXN0ZWQgc3RhdGljDQo+ID4gY29kZSBhbmFs
eXNpcy4gSXQgaGFzIG5vdCBiZWVuIG9ic2VydmVkIG9uIGhhcmR3YXJlLCBhbmQgdGhlIGZpeCBo
YXMNCj4gPiBub3QgYmVlbiB0ZXN0ZWQgb24gcmVhbCBoYXJkd2FyZS4NCj4gPg0KPiA+IEZpeGVz
OiAxYTQ5Y2Y4MTRmZTEgKCJpZHBmOiBhZGQgVHggdGltZXN0YW1wIGZsb3dzIikNCj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBLb25zdGFudGluIElsaWNoZXYgPGtvbnN0YW50aW4uaWxpY2hldkBpbnRlbC5j
b20+DQo+ID4gLS0tDQo+ID4gICBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lkcGZf
cHRwLmMgfCA4MyArKysrKysrKysrKysrKysrKystLS0tDQo+ID4gICBkcml2ZXJzL25ldC9ldGhl
cm5ldC9pbnRlbC9pZHBmL2lkcGZfcHRwLmggfCAgNCArKw0KPiA+ICAgMiBmaWxlcyBjaGFuZ2Vk
LCA3MyBpbnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkNCj4gDQo+IFsuLi5dDQo+IA0KPiA+
IEBAIC0zODIsOCArMzg2LDEwIEBAIHN0YXRpYyBpbnQgaWRwZl9wdHBfdXBkYXRlX2NhY2hlZF9w
aGN0aW1lKHN0cnVjdA0KPiBpZHBmX2FkYXB0ZXIgKmFkYXB0ZXIpDQo+ID4gICAJICogVGhlc2Ug
dmFsdWVzIGFyZSB1c2VkIHRvIGV4dGVuZCBUeCB0aW1lc3RhbXAgdmFsdWVzIHRvIDY0IGJpdA0K
PiA+ICAgCSAqIGV4cGVjdGVkIGJ5IHRoZSBzdGFjay4NCj4gPiAgIAkgKi8NCj4gPiAtCVdSSVRF
X09OQ0UoYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3RpbWUsIHN5c3RpbWUpOw0KPiA+IC0JV1JJ
VEVfT05DRShhZGFwdGVyLT5wdHAtPmNhY2hlZF9waGNfamlmZmllcywgamlmZmllcyk7DQo+ID4g
KwlzcGluX2xvY2tfYmgoJmFkYXB0ZXItPnB0cC0+Y2FjaGVkX3BoY19zbmFwc2hvdF9sb2NrKTsN
Cj4gPiArCWFkYXB0ZXItPnB0cC0+Y2FjaGVkX3BoY190aW1lID0gc3lzdGltZTsNCj4gPiArCWFk
YXB0ZXItPnB0cC0+Y2FjaGVkX3BoY19qaWZmaWVzID0gamlmZmllczsNCj4gPiArCXNwaW5fdW5s
b2NrX2JoKCZhZGFwdGVyLT5wdHAtPmNhY2hlZF9waGNfc25hcHNob3RfbG9jayk7DQo+ID4NCj4g
PiAgIAlpZHBmX2Zvcl9lYWNoX3Zwb3J0KGFkYXB0ZXIsIHZwb3J0KSB7DQo+ID4gICAJCXN0cnVj
dCBpZHBmX3FfdmVjX3JzcmMgKnJzcmM7DQo+IA0KPiBbLi4uXQ0KPiANCj4gPiBAQCAtNjI1LDEw
ICs2NjYsMTYgQEAgdTY0IGlkcGZfcHRwX3RzdGFtcF9leHRlbmRfMzJiX3RvXzY0Yih1NjQNCj4g
Y2FjaGVkX3BoY190aW1lLCB1MzIgaW5fdGltZXN0YW1wKQ0KPiA+ICAgICovDQo+ID4gICB1NjQg
aWRwZl9wdHBfZXh0ZW5kX3RzKHN0cnVjdCBpZHBmX3Zwb3J0ICp2cG9ydCwgdTY0IGluX3RzdGFt
cCkNCj4gPiAgIHsNCj4gPiArCXVuc2lnbmVkIGxvbmcgY2FjaGVkX3BoY19qaWZmaWVzLCBkaXNj
YXJkX3RpbWU7DQo+ID4gICAJc3RydWN0IGlkcGZfcHRwICpwdHAgPSB2cG9ydC0+YWRhcHRlci0+
cHRwOw0KPiA+IC0JdW5zaWduZWQgbG9uZyBkaXNjYXJkX3RpbWU7DQo+ID4gKwl1NjQgY2FjaGVk
X3BoY190aW1lOw0KPiA+ICsNCj4gPiArCXNwaW5fbG9jaygmcHRwLT5jYWNoZWRfcGhjX3NuYXBz
aG90X2xvY2spOw0KPiA+ICsJY2FjaGVkX3BoY190aW1lID0gcHRwLT5jYWNoZWRfcGhjX3RpbWU7
DQo+ID4gKwljYWNoZWRfcGhjX2ppZmZpZXMgPSBwdHAtPmNhY2hlZF9waGNfamlmZmllczsNCj4g
PiArCXNwaW5fdW5sb2NrKCZwdHAtPmNhY2hlZF9waGNfc25hcHNob3RfbG9jayk7DQo+IA0KPiBz
byBub3cgZXZlcnkgdHhxIHdvcmtlciB3aWxsIGZpZ2h0IGZvciBhIGFkYXB0ZXItd2lkZSBzcGlu
IGxvY2sgcGVyIGVhY2ggVFgNCj4gdGltZXN0YW1wPyB0aGlzIGxvY2sgd2lsbCBiZSBjb250ZW5k
ZWQgb24gYW55IG1lYW5pbmdmdWwgYW1vdW50IG9mIHRyYWZmaWMuDQo+IHBsZWFzZSwgY29uc2lk
ZXIgdXNpbmcgc2VxbG9jayB0byBub3Qgc3RhcnZlIHJlYWRlcnMuDQoNClRoYW5rIHlvdSBmb3Ig
dGhlIHJldmlldyEgSSBhZ3JlZSB0aGF0IGFuIGFkYXB0ZXItd2lkZSBsb2NrIHdvdWxkIGJlDQpj
b25jZXJuaW5nIGlmIHRoZSBUeCBxdWV1ZXMgdG9vayBpdCBpbmRlcGVuZGVudGx5IG9uIHRoZSBj
b21wbGV0aW9uDQpwYXRoLiBIb3dldmVyLCBJIGRvbid0IHRoaW5rIHRoYXQgaXMgdGhlIGNhc2Ug
Zm9yIHRoaXMgcGF0Y2guDQoNClRoZSBvbmx5IHJlYWRlciBpcyBpZHBmX3B0cF9leHRlbmRfdHMo
KSwgd2hpY2ggaXMgY2FsbGVkIHdoZW4gYSBUeA0KdGltZXN0YW1wIG1haWxib3ggcmVzcG9uc2Ug
aXMgcHJvY2Vzc2VkLiBUaG9zZSByZXNwb25zZXMgYXJlIGhhbmRsZWQgYnkNCnRoZSBhZGFwdGVy
J3MgbWJ4X3Rhc2ssIHJhdGhlciB0aGFuIGJ5IGluZGl2aWR1YWwgVHggcXVldWUgd29ya2Vycy4N
CkNvbnNlcXVlbnRseSwgdGhlIFR4IHF1ZXVlcyBkbyBub3QgY29uY3VycmVudGx5IGFjcXVpcmUg
dGhpcyBsb2NrIHRvDQpyZWFkIHRoZSBzbmFwc2hvdC4NCg0KVGhlIGxvY2sgcHJvdGVjdHMgb25s
eSB0aGUgY29weSBvZiB0aGUgY2FjaGVkIFBIQyB0aW1lIGFuZCBpdHMgamlmZmllcy4NCkl0IGlz
IG5vdCBoZWxkIGFjcm9zcyB0aGUgUEhDIHJlYWQgb3IgYW55IG1haWxib3ggb3BlcmF0aW9uLiBJ
dCBjYW4NCnN0aWxsIGNvbnRlbmQgd2l0aCBhIGNhY2hlIHVwZGF0ZSwgYnV0IHRoZSBwZXJpb2Rp
YyB1cGRhdGUgcnVucyBldmVyeQ0KNTAwIG1zLCB3aXRoIGFkZGl0aW9uYWwgdXBkYXRlcyBvbiBj
bG9jayBjaGFuZ2VzLiBUaGUgbG9jayBpcyBhbHNvDQp0YWtlbiBvbmx5IHdoZW4gcHJvY2Vzc2lu
ZyBhIHJldHVybmVkIGhhcmR3YXJlIFR4IHRpbWVzdGFtcCwgbm90IGZvcg0KZXZlcnkgdHJhbnNt
aXR0ZWQgcGFja2V0Lg0KDQpBIHNlcWxvY2sgd291bGQgYWxzbyBiZSBhIHZhbGlkIHdheSB0byBy
ZWFkIHRoZSBwYWlyIGNvbnNpc3RlbnRseS4NCkdpdmVuIHRoZSBleGlzdGluZyBzZXJpYWxpemF0
aW9uIG9mIHRoZSByZWFkZXJzIGFuZCB0aGUgc2hvcnQgY3JpdGljYWwNCnNlY3Rpb24sIHRob3Vn
aCwgSSdkIHByZWZlciB0byBrZWVwIHRoZSBzcGlubG9jayBmb3IgdGhpcyBmaXggcmF0aGVyDQp0
aGFuIGludHJvZHVjZSBhIHJldHJ5IGxvb3AuDQoNCldvdWxkIHlvdSBiZSBPSyB3aXRoIGtlZXBp
bmcgaXQgYXMgaXM/IFBsZWFzZSBsZXQgbWUga25vdyBpZiBJIG1pc3NlZA0KYW5vdGhlciBwYXRo
IHRoYXQgY2FsbHMgaWRwZl9wdHBfZXh0ZW5kX3RzKCkgY29uY3VycmVudGx5Lg0KDQo+IA0KPiA+
DQo+ID4gLQlkaXNjYXJkX3RpbWUgPSBwdHAtPmNhY2hlZF9waGNfamlmZmllcyArIDIgKiBIWjsN
Cj4gPiArCWRpc2NhcmRfdGltZSA9IGNhY2hlZF9waGNfamlmZmllcyArIDIgKiBIWjsNCj4gPg0K
PiA+ICAgCWlmICh0aW1lX2lzX2JlZm9yZV9qaWZmaWVzKGRpc2NhcmRfdGltZSkpIHsNCj4gPiAg
IAkJdTY0X3N0YXRzX3VwZGF0ZV9iZWdpbigmdnBvcnQtPnRzdGFtcF9zdGF0cy5zdGF0c19zeW5j
KTsNCj4gPiBAQCAtNjM4LDcgKzY4NSw3IEBAIHU2NCBpZHBmX3B0cF9leHRlbmRfdHMoc3RydWN0
IGlkcGZfdnBvcnQgKnZwb3J0LCB1NjQNCj4gaW5fdHN0YW1wKQ0KPiA+ICAgCQlyZXR1cm4gMDsN
Cj4gPiAgIAl9DQo+ID4NCj4gPiAtCXJldHVybiBpZHBmX3B0cF90c3RhbXBfZXh0ZW5kXzMyYl90
b182NGIocHRwLT5jYWNoZWRfcGhjX3RpbWUsDQo+ID4gKwlyZXR1cm4gaWRwZl9wdHBfdHN0YW1w
X2V4dGVuZF8zMmJfdG9fNjRiKGNhY2hlZF9waGNfdGltZSwNCj4gPiAgIAkJCQkJCSBsb3dlcl8z
Ml9iaXRzKGluX3RzdGFtcCkpOw0KPiA+ICAgfQ0KPiA+DQo+ID4gQEAgLTc4MCw3ICs4MjcsOSBA
QCBzdGF0aWMgbG9uZyBpZHBmX3B0cF9kb19hdXhfd29yayhzdHJ1Y3QNCj4gcHRwX2Nsb2NrX2lu
Zm8gKmluZm8pDQo+ID4gICB7DQo+ID4gICAJc3RydWN0IGlkcGZfYWRhcHRlciAqYWRhcHRlciA9
IGlkcGZfcHRwX2luZm9fdG9fYWRhcHRlcihpbmZvKTsNCj4gPg0KPiA+ICsJbXV0ZXhfbG9jaygm
YWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3VwZGF0ZV9sb2NrKTsNCj4gPiAgIAlpZHBmX3B0cF91
cGRhdGVfY2FjaGVkX3BoY3RpbWUoYWRhcHRlcik7DQo+ID4gKwltdXRleF91bmxvY2soJmFkYXB0
ZXItPnB0cC0+Y2FjaGVkX3BoY191cGRhdGVfbG9jayk7DQo+ID4NCj4gPiAgIAlyZXR1cm4gbXNl
Y3NfdG9famlmZmllcyg1MDApOw0KPiA+ICAgfQ0KPiA+IEBAIC05NjMsMTAgKzEwMTIsMTIgQEAg
aW50IGlkcGZfcHRwX2luaXQoc3RydWN0IGlkcGZfYWRhcHRlciAqYWRhcHRlcikNCj4gPiAgIAl9
DQo+ID4NCj4gPiAgIAlzcGluX2xvY2tfaW5pdCgmYWRhcHRlci0+cHRwLT5yZWFkX2Rldl9jbGtf
bG9jayk7DQo+ID4gKwlzcGluX2xvY2tfaW5pdCgmYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3Nu
YXBzaG90X2xvY2spOw0KPiA+ICsJbXV0ZXhfaW5pdCgmYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhj
X3VwZGF0ZV9sb2NrKTsNCj4gPg0KPiA+ICAgCWVyciA9IGlkcGZfcHRwX2NyZWF0ZV9jbG9jayhh
ZGFwdGVyKTsNCj4gPiAgIAlpZiAoZXJyKQ0KPiA+IC0JCWdvdG8gZnJlZV9wdHA7DQo+ID4gKwkJ
Z290byBkZXN0cm95X211dGV4Ow0KPiA+DQo+ID4gICAJaWYgKGFkYXB0ZXItPnB0cC0+Z2V0X2Rl
dl9jbGtfdGltZV9hY2Nlc3MgIT0gSURQRl9QVFBfTk9ORSkNCj4gPiAgIAkJcHRwX3NjaGVkdWxl
X3dvcmtlcihhZGFwdGVyLT5wdHAtPmNsb2NrLCAwKTsgQEAgLTEwMDAsNg0KPiArMTA1MSw5IEBA
DQo+ID4gaW50IGlkcGZfcHRwX2luaXQoc3RydWN0IGlkcGZfYWRhcHRlciAqYWRhcHRlcikNCj4g
PiAgIAlwdHBfY2xvY2tfdW5yZWdpc3RlcihhZGFwdGVyLT5wdHAtPmNsb2NrKTsNCj4gPiAgIAlh
ZGFwdGVyLT5wdHAtPmNsb2NrID0gTlVMTDsNCj4gPg0KPiA+ICtkZXN0cm95X211dGV4Og0KPiA+
ICsJbXV0ZXhfZGVzdHJveSgmYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3VwZGF0ZV9sb2NrKTsN
Cj4gPiArDQo+ID4gICBmcmVlX3B0cDoNCj4gPiAgIAlrZnJlZShhZGFwdGVyLT5wdHApOw0KPiA+
ICAgCWFkYXB0ZXItPnB0cCA9IE5VTEw7DQo+ID4gQEAgLTEwMjksNiArMTA4Myw3IEBAIHZvaWQg
aWRwZl9wdHBfcmVsZWFzZShzdHJ1Y3QgaWRwZl9hZGFwdGVyICphZGFwdGVyKQ0KPiA+ICAgCQlw
dHBfY2xvY2tfdW5yZWdpc3RlcihwdHAtPmNsb2NrKTsNCj4gPiAgIAl9DQo+ID4NCj4gPiArCW11
dGV4X2Rlc3Ryb3koJnB0cC0+Y2FjaGVkX3BoY191cGRhdGVfbG9jayk7DQo+ID4gICAJa2ZyZWUo
cHRwKTsNCj4gPiAgIAlhZGFwdGVyLT5wdHAgPSBOVUxMOw0KPiA+ICAgfQ0KPiA+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lkcGZfcHRwLmgNCj4gPiBiL2Ry
aXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYvaWRwZl9wdHAuaA0KPiA+IGluZGV4IDc4NWRh
MDNlNGNmNS4uMGNmM2M1MGJmZWMxIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVy
bmV0L2ludGVsL2lkcGYvaWRwZl9wdHAuaA0KPiA+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0
L2ludGVsL2lkcGYvaWRwZl9wdHAuaA0KPiA+IEBAIC0xNjUsNiArMTY1LDggQEAgc3RydWN0IGlk
cGZfcHRwX3Zwb3J0X3R4X3RzdGFtcF9jYXBzIHsNCj4gPiAgICAqIEBjbWQ6IEhXIHNwZWNpZmlj
IGNvbW1hbmQgbWFza3MNCj4gPiAgICAqIEBjYWNoZWRfcGhjX3RpbWU6IGEgY2FjaGVkIGNvcHkg
b2YgdGhlIFBIQyB0aW1lIGZvciB0aW1lc3RhbXANCj4gZXh0ZW5zaW9uDQo+ID4gICAgKiBAY2Fj
aGVkX3BoY19qaWZmaWVzOiBqaWZmaWVzIHdoZW4gY2FjaGVkX3BoY190aW1lIHdhcyBsYXN0DQo+
ID4gdXBkYXRlZA0KPiA+ICsgKiBAY2FjaGVkX3BoY191cGRhdGVfbG9jazogc2VyaWFsaXplcyBQ
SEMgY2hhbmdlcyBhbmQgY2FjaGVkIHRpbWUNCj4gPiArIHVwZGF0ZXMNCj4gPiArICogQGNhY2hl
ZF9waGNfc25hcHNob3RfbG9jazogcHJvdGVjdHMgdGhlIGNhY2hlZCBQSEMgdGltZSBhbmQgaXRz
DQo+ID4gKyBqaWZmaWVzDQo+ID4gICAgKiBAZGV2X2Nsa19yZWdzOiB0aGUgc2V0IG9mIHJlZ2lz
dGVycyB0byBhY2Nlc3MgdGhlIGRldmljZSBjbG9jaw0KPiA+ICAgICogQGNhcHM6IFBUUCBjYXBh
YmlsaXRpZXMgbmVnb3RpYXRlZCB3aXRoIHRoZSBDb250cm9sIFBsYW5lDQo+ID4gICAgKiBAZ2V0
X2Rldl9jbGtfdGltZV9hY2Nlc3M6IGFjY2VzcyB0eXBlIGZvciBnZXR0aW5nIHRoZSBkZXZpY2UN
Cj4gPiBjbG9jayB0aW1lIEBAIC0xODYsNiArMTg4LDggQEAgc3RydWN0IGlkcGZfcHRwIHsNCj4g
PiAgIAlzdHJ1Y3QgaWRwZl9wdHBfY21kIGNtZDsNCj4gPiAgIAl1NjQgY2FjaGVkX3BoY190aW1l
Ow0KPiA+ICAgCXVuc2lnbmVkIGxvbmcgY2FjaGVkX3BoY19qaWZmaWVzOw0KPiA+ICsJc3RydWN0
IG11dGV4IGNhY2hlZF9waGNfdXBkYXRlX2xvY2s7DQo+ID4gKwlzcGlubG9ja190IGNhY2hlZF9w
aGNfc25hcHNob3RfbG9jazsNCj4gPiAgIAlzdHJ1Y3QgaWRwZl9wdHBfZGV2X2Nsa19yZWdzIGRl
dl9jbGtfcmVnczsNCj4gPiAgIAl1MzIgY2FwczsNCj4gPiAgIAllbnVtIGlkcGZfcHRwX2FjY2Vz
cyBnZXRfZGV2X2Nsa190aW1lX2FjY2VzczoyOw0KDQo=
