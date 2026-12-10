Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCE1606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LwO41P5z;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=axnGdtnC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A70160AFC;
	Thu, 10 Dec 2026 16:50:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pkQPvc-dFJdZ; Thu, 10 Dec 2026 16:50:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F07A60B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921403;
	b=MDjo65WwIb7Pl19oJn5zP+pCMSev+oGYSRIvqzeHVcSm0lj2e9MgdPS9oYg4iKMhoa5/
	 vLCxvNJJhk3RYRd6XfHGS81W3GGjfS9z3I2AjbPqkZjvZoY/oehX71pLRe9Z648BC0c5v
	 cU0xkfbIiQZ4zhM012aHCaQQwY3PYjV1CP5RrFbmqVzBuLfz2bkCT5F4DALL1ehmYBINI
	 I0LbRPikpJNqvNhqwK9b4lPpxgvPw+k5Oqbf81CLpW1DUPKf6OFZzKOdkXGVHBUl8r2Rj
	 86Cjvce+ZhSuAjRLVBQ2iDKEF1QPNxb4sIcp3fG5uX8eVc7HeVhhqHwLukm94xngx7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921403;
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
	bh=koYTHE3+F0zcurqtQlWLd0Ku6LYD/0BBwlBUVVnrwW0=;
	b=WFiaLu9GLzFvopGOWjfIgX5TagZ55ddviF86WvwQe3J6/BsAnT5gUXfzG7sGg2fW9foj
	 OIOU5eexU1gDqJP5k8+UHAhWJtomYvZkH74t5HOXW0dQ8wNXpMqeSwL2jT2xOzKLG3n7A
	 Vz8PF+tVq9bvumayEWZe3mGreySDC0pVc3EpX/OfTpLpXVUo7w2eVZbQm4b4+Pq4oEuxI
	 t2KhRV8mH0xlp7VHuVgz0xfz8HDAW8qzw5hTkLYuEVxhvSh7lpovkXL++YmPgXItB1t0x
	 69HgJE4La6Ik5c8IXpsbMuQ1GEoewTUR7PEfkRDbhm4C0HDIM3Z+SQi9RdUPgikFFSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796921403;
	bh=koYTHE3+F0zcurqtQlWLd0Ku6LYD/0BBwlBUVVnrwW0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LwO41P5zAeUF7nOsDnlFLEO9nw2cwyIt1Puo2dA3J+bpYJRI3QAhz5hmCXXUTB1/4
	 uWVFM+TBVvLUs/Rpueh/q4evZnVYJj7u1WCQs10HYjBvIuC0wIUfQ76/fRJhjtjvjn
	 0RZd3KGCP4o15gf2vrgOZEaBXXXCjT/lmpyCHhPEDs6lzb++RumtKyex9WKaICWCMy
	 UtDoMqDLVxPf7NP7aRfw6boFS0q1tIOME7PKED3osu82Grn/r9Q5mGW857UvWaMUSB
	 R2yIqjimBSo1FOgtVpp5vrwnrUXdYoEdlIDNBK4wPAk1je/cE4+WS2j6Hm95LNa0+O
	 aXrjCQBU9p6HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F07A60B13;
	Thu, 10 Dec 2026 16:50:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3470A2FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:50:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 25FFB82081
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:50:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H2MtSY94nc5y for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:50:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1897A81E5A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=ayush1x.singh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=axnGdtnC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1897A81E5A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796921401; x=1828457401;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=koYTHE3+F0zcurqtQlWLd0Ku6LYD/0BBwlBUVVnrwW0=;
 b=axnGdtnC7PAY0/lzAHBCkYVI5eVy1ycvxGUqipw8zusEFFl0rVc/oC5x
 3HYZAkrHnKrvf0GROjTy7Yw0sgnzmrJ9YViIDzuz2/p5vReGkHxqe5Nmj
 ldZYvPXuv0/vb25nyBimyAcDqF10rllWU/2S5u2ZxZIt6hwTTNrNZKZTp
 cW14nFBIh0EQ5ytXf8CthmO5X+0tGAT63RRQr+rDHqB4wnbMfz2DIrzXb
 HSmJDDMR8YpV+Ik7EQjZ93EUZeDP93FKiAEp/WBR8C2S3i0YpP0S18SCD
 Fat8pP7+emFBCtkc2P2VX0VXROzwJ84bObR0OKhAeVnQj8eeW7x4IQkHV w==;
X-CSE-ConnectionGUID: GQfTuj1gTZKBO2Q36/otcg==
X-CSE-MsgGUID: DMfp1a00SxmWaZ3QI3KCKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5797481"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5797481"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 08:50:00 -0800
X-CSE-ConnectionGUID: 7ShQjzObRkinf1q3LI8+gw==
X-CSE-MsgGUID: 77r13C/YStWN2KUgYZtIrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15521472"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 08:50:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:49:59 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 08:49:59 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:49:59 -0800
Received: from DM6PR11MB3978.namprd11.prod.outlook.com (2603:10b6:5:19a::14)
 by DS0PR11MB7830.namprd11.prod.outlook.com (2603:10b6:8:f2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:49:57 +0000
Received: from DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca]) by DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:49:57 +0000
From: "Singh, Ayush1X" <ayush1x.singh@intel.com>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>
CC: "Staniszewski, Jakub" <jakub.staniszewski@intel.com>, Simon Horman
 <horms@kernel.org>
Subject: RE: [PATCH iwl-net v2] ice: fix FDB deletion
Thread-Topic: [PATCH iwl-net v2] ice: fix FDB deletion
Thread-Index: AQHdVZ/BhjkW9DNv/06YrqPmfx6LcLdW4M+Q
Date: Thu, 10 Dec 2026 16:49:57 +0000
Message-ID: <DM6PR11MB39786DCFF6B7C1C265894BF3A5542@DM6PR11MB3978.namprd11.prod.outlook.com>
References: <20261006143223.2879430-1-aleksandr.loktionov@intel.com>
In-Reply-To: <20261006143223.2879430-1-aleksandr.loktionov@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3978:EE_|DS0PR11MB7830:EE_
x-ms-office365-filtering-correlation-id: 805e78b8-eb4a-4ade-2fe3-08df56dd9f61
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|260925022911599003|38070700021|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021135927099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: HChzzte0UJQOH4wKjy2NUuSrTS9VASAr0zPzzd3i5iajd1mE2llL4zK8UFkKt4qAoHdK3JyAu7qL1pxuoSwDlgGG/zmPiMnvHH4L2fQeRCDdO4/jV4wiEGny17mjgw553yk/rmA1tCFAErLVwoD/LRFmbj5/ygo9ijmBFuy9jFyBt+GiZedYYXzcOU6fmOa2eSa0R3BFlyrAjzIiUM1/ZFtsiSmWlG5miUOLMcZyA4mICA14QSkue9Evy1e9pVzYDR0zg13gc6o2HxKfcPdWGD335c6Bjr/WCcO0LiI3NP+S+Cg5/HmaRz07I2TyhRZuQ9+t7cdQmRNltDU1+pDcOf5vcv9GDmDeCUUsk5nvWpq4rfKzrFt/edtJ+z97rO0iu8vVv27lq7odqXRsjm209eILauLmLRCQHGinRkfVP2st2lyT6MScyFc6dfZ+lmxFlle4iliFYhWmj+IXB7Qa6vln7GJZh5z7nZasKNMMyZioUlQJ1s44Nzlsq03Z79NnScFx5Yg/fqmAZ5cQMucR5gqgb723uneOcXzPKyoxhKi0uaGWKPVJSS0jkr+53puGQQHn7BKm3zXUO9US+3ELnxs7YfxHVkaqHFSTXZr4cZYSV9mwe+FAL33rqRHXhMV1a+3C8G0gxjxafHI3Mh/HbHApuDH7KIR69SrpdxTdafxfLv+S5KRmocEW4Rzv2tMhenFyHtLozkOFZIlTr54nU9a6FVg+wqFEagMdmTjpjiU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3978.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(260925022911599003)(38070700021)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021135927099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WWJTd1E3UWYxdHNET05mZlZ6RmExbDV0S0xzMGhwSnU5ci9TcERJajIwSndW?=
 =?utf-8?B?TlBVaEUyaVUrck1vWmtJc1BoM3NNTys0RHNFNTVNd0xQdVI4ckFBWWl0MHpQ?=
 =?utf-8?B?UnVucW1EVTNQVXNYREdzYitYaU54d0hjZ1czdVBORGZTR2VoSmU0eFJKb0p6?=
 =?utf-8?B?UkkzVWFrZ3FLSXRSdDl6T08vcldic2t1cnVDaUpPOFdHa29yRVJlZFIvQXJR?=
 =?utf-8?B?RWI1N2N3L1VuVjZZZmZFT3ZXcW9rRWNHb1htNzA0M1Y5RGF5MWhBZnZ3NzFu?=
 =?utf-8?B?RFJrMHJqWHcvcyt0T1JUL0VvWXdkUW9QRGhldlF4UjZLc04vc0JVUUY4dys4?=
 =?utf-8?B?VXlOZUNJVGNabVFuNlBoMjlIeUxpc3d3THVSR2RSd1JZK2NhbXZTQlM2bGNk?=
 =?utf-8?B?UUJZcTZjdkw3Q3A3b2xtNFh0bkwybU9qUjlPZ2tZVU1mankzKzdVS0NaRVY2?=
 =?utf-8?B?bWE2Yzgyb09XVXRLNm16L1lpWllsT0FZeDRROVZEKzdtT3hvbmlrOWVVSS83?=
 =?utf-8?B?b3Fkb3B3TEZ5a0RNZ2pwWVVGMFgxU2dYa2NrQVZTWU0raHpRRE81alZIdUdF?=
 =?utf-8?B?ajFqSHQzRllxZW1jSGVoMll1MmFtcWpIbEdqVnhCVWdhY1BmTUVMcFFUVkZP?=
 =?utf-8?B?MzQ5eWM0UWJRbWlObHJXN09qbFFEYjBiN0ZWOTg0SVdCTHkvMFUxZ3JweEJN?=
 =?utf-8?B?R3FNeFZ1RUVDNlFLbzV6NG1MTjgwUXl2Z0FJY0pUUHRJZXVRNTd2aTVYS2JH?=
 =?utf-8?B?OUR0V2xwcUdtQ1Fad2tKZEl0UGQzU0grcnVpVHRqSzh0bkc4cGJZYnovQzRv?=
 =?utf-8?B?ci9Iem1uRXBMbWNWMDdtSy92NUwvYmw5anRhVG0vWUNzL0dQeis5UDJSb1pq?=
 =?utf-8?B?UG1may85V25ZbWY4aDc1VEtHblNtc1NCc0dNVnc1RThraWJzZ0hLeGI3ZEFt?=
 =?utf-8?B?VkJ3ZjNjbHlEZ3drT202S2hBdkdBUkRjRWV5L2VuYlczNnFaWTBXS2xqVVVG?=
 =?utf-8?B?ZUdaNzc1aFJVbVFPdCtFcjcyclVPOEVCR2NXUm8xWDZZbmFuRy8vLzZqQUNl?=
 =?utf-8?B?RXNRUWRZcGY3UkkwMzN1NytDeXVyWm8xSjI3RTI2YTd4VTUwTVp0WnZDTmdj?=
 =?utf-8?B?UndVNWNqcTIyUEVRS1lIVFY1RmNCQVhsaERLR2FCTlNoNnJ2a0xpNlpmcEE4?=
 =?utf-8?B?YW9EZGlyT0lVUFZWOUFYY2pNV3RhVUpQazBlTVJHczlubDl3UTRLT09CTXNm?=
 =?utf-8?B?SWFXYjdmWWEyZjkycFVpby9DcE9OZ0UreXNwTzBhRE1JSTdUajVKa0VteG1x?=
 =?utf-8?B?cW9iSWN3WU1YTW1IQ0pCTXZIbmR3Y1pXQzUxSGxSVjZvYlFYOVljR1BZeFJM?=
 =?utf-8?B?Y2NLeDVYVG80NUNza2JKTTFHcmxOVVFadGJ1U0hzekt2cDdxUnVZMUp0dWlE?=
 =?utf-8?B?MkFYVDFTaHVJVk15ZzJiQWZTdVJOYTZiZE5wNlNkeEc2b3ZCeWtsODFRQ0pp?=
 =?utf-8?B?QURxaGJ6WEIvVlZDQVMvend0cXdyZE5Rc0tKSEZOei9RTTY5dlJaaHVuY0pB?=
 =?utf-8?B?eUJWdktHSEc5UEVoVXdSMG00NXlGdGJ1RmJ4aWhYYStzcFZmaWZDUisxWE1n?=
 =?utf-8?B?V1UveWNKV3lCUVRQcHhvd1AxOU9yWWYzTVJuZCtMQ3A0UTdldVEzTU5PS0hU?=
 =?utf-8?B?bTVjY1YveWlyRTNtd1kvamlEOXVYRnBUN1poYTd4OU9hMjRCQ0tDQUxpaS9B?=
 =?utf-8?B?RjZrOEUrRTVDV0VKc0tadkhIZU8vZlFiNENwRFhoZkd1NDRhak5hY3JCQmdE?=
 =?utf-8?B?UTdIOGc2aTAvZ1FFSGpwQUNqMDJFZ2xOTWU1WklkQ2l6a2lSczZxWG1qSlNo?=
 =?utf-8?B?OXNkSUJ4MVZRNjFyVkUrOXl5S3g0aFV3VWJadHNzbDVWK2llbDVpMC9ZMVVC?=
 =?utf-8?B?cVZQWFRFTVpLckMzODZNOUhKNkJ3UExnNUh1UWRib2czWDBlcTcvd2FjNGJr?=
 =?utf-8?B?QlRManB0cWc5andHcGN4QjJ0NkppbjhUR3ZpQi9ZbzlHcE9YYnd4N0JzSmRu?=
 =?utf-8?B?cnlRU1BTeld1dEJMQitmYTRtNHNLRHVVeHhrcUxzQmdIQTJXWmdGbUpyVjJB?=
 =?utf-8?B?byt5N1JxaTF2dTlqcTQ1RnZFS3JGYjVGSVM5dHFGUWZxUVlpZktBY1FPeUlo?=
 =?utf-8?B?OEVMcXhwQlR6b0l4R1JJQmFEVDlKamJaS1g1eHRIcjRlSEE5OHB1anZCTmU2?=
 =?utf-8?B?ZGh0Y3FwZ1F4RlZkOG5ZZERXbHhNSVlyNEw2bDhCaWVHN1E5Z2NiZE9vb05s?=
 =?utf-8?B?S0lmaWFtZVhIZDVwaDJXOVhQS1htUWxUZUVrZGd6ampEMUlRZDk5Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Yc6zAfsGgoZqyJst439caOsZRt8YGeVDn0WvBKxmTAZpiF4/BA3sNKlAoHDtQAiLk6YYHrDI1AIxyTIl91apVp8fPHLFXjov6ecYsI4SCxz0PFo1MygKdQadarOnIZJdjduUzffqJFhEMerJ2T0j2L/z0A5GLgEbNv8eK/qDyLBxnmlDZ8eogKo89oFgLFMi8wB3Pgu/z/lFGmSu+dfIVXE3ZcFy/Gu8aGBTl7WlsBXzABWpZNbOthhd+soR8WZWnDKqL+CWtPjCFH+jMDIzoXMBZAmd4ZAFv7GBtSmblFEVF2ZKTeVs+ownJ+pJuq6lwQv2OnkXUn9+KBNCz8pqqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3978.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 805e78b8-eb4a-4ade-2fe3-08df56dd9f61
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:49:57.1076 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XgWNveDIHHIV174VgJkynlDgTQ+D8l8080w2Q7GN2pQRGrE5Rc8Tb+Sau0UUWe9gz0z0ihH+nai1PoFnlASAtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7830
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEFsZWtzYW5kciBMb2t0aW9u
b3YgPGFsZWtzYW5kci5sb2t0aW9ub3ZAaW50ZWwuY29tPiANCj4gU2VudDogMDYgT2N0b2JlciAy
MDI2IDIwOjAyDQo+IFRvOiBpbnRlbC13aXJlZC1sYW5AbGlzdHMub3N1b3NsLm9yZzsgTmd1eWVu
LCBBbnRob255IEwgPGFudGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29tPjsgTG9rdGlvbm92LCBBbGVr
c2FuZHIgPGFsZWtzYW5kci5sb2t0aW9ub3ZAaW50ZWwuY29tPg0KPiBDYzogU3RhbmlzemV3c2tp
LCBKYWt1YiA8amFrdWIuc3RhbmlzemV3c2tpQGludGVsLmNvbT47IFNpbW9uIEhvcm1hbiA8aG9y
bXNAa2VybmVsLm9yZz4NCj4gU3ViamVjdDogW1BBVENIIGl3bC1uZXQgdjJdIGljZTogZml4IEZE
QiBkZWxldGlvbg0KPg0KPiBGcm9tOiBKYWt1YiBTdGFuaXN6ZXdza2kgPGpha3ViLnN0YW5pc3pl
d3NraUBpbnRlbC5jb20+DQo+DQo+IENvcnJlY3QgdGhlIGxvZ2ljIGluIG5kb19mZGJfZGVsKCkg
dG8gYWxpZ24gd2l0aCBvdGhlciBkcml2ZXJzIGluIHVwc3RyZWFtLiBUaGUgY29uZGl0aW9uIHdh
cyBpbnZlcnRlZCDigJQgaXQgd2FzIHJlamVjdGluZyBwZXJtYW5lbnQNCj4gKE5VRF9QRVJNQU5F
TlQpIE1BQyBhZGRyZXNzZXMgd2hpbGUgYWxsb3dpbmcgbm9uLXBlcm1hbmVudCBvbmVzIHRvIGJl
IGRlbGV0ZWQsIHdoaWNoIGlzIHRoZSBvcHBvc2l0ZSBvZiB0aGUgaW50ZW5kZWQgYmVoYXZpb3Iu
DQo+DQo+IFRoZSBjb3JyZWN0IGxvZ2ljIGlzIHRvIHJlamVjdCBkZWxldGlvbiBvZiBub24tcGVy
bWFuZW50IGVudHJpZXMsIG1pcnJvcmluZyB0aGUgZml4IGFwcGxpZWQgdG8gbmRvX2RmbHRfZmRi
X2RlbCgpIGluIGNvbW1pdCA2NDUzNTk5MzAyMzENCj4gKCJydG5ldGxpbms6IEZpeCBpbnZlcnRl
ZCBjaGVjayBpbiBuZG9fZGZsdF9mZGJfZGVsKCkiKS4NCj4NCj4gQWxzbyBhZGQgaXNfbGlua19s
b2NhbF9ldGhlcl9hZGRyKCkgdG8gdGhlIHVuaWNhc3QgYnJhbmNoIG9mDQppY2VfZmRiX2RlbCgp
IHRvIG1pcnJvciBpY2VfZmRiX2FkZCgpLCB3aGljaCBhbHJlYWR5IGhhbmRsZXMgbGluay1sb2Nh
bCBhZGRyZXNzZXMgYXMgdW5pY2FzdCB2aWEgZGV2X3VjX2FkZF9leGNsKCkuIFdpdGhvdXQgdGhp
cywgYSBsaW5rLWxvY2FsIGFkZHJlc3MgYWRkZWQgdmlhIGljZV9mZGJfYWRkKCkgd291bGQgZmFs
bCB0aHJvdWdoIHRvIGRldl9tY19kZWwoKSBvbiBkZWxldGlvbiBhbmQgZmFpbCB0byBiZSByZW1v
dmVkLg0KPg0KPiBGaXhlczogZTk0ZDQ0Nzg2NjkzNTdjZCAoImljZTogSW1wbGVtZW50IGZpbHRl
ciBzeW5jLCBORE8gb3BlcmF0aW9ucyBhbmQgYnVtcCB2ZXJzaW9uIikNCj4gU2lnbmVkLW9mZi1i
eTogSmFrdWIgU3RhbmlzemV3c2tpIDxqYWt1Yi5zdGFuaXN6ZXdza2lAaW50ZWwuY29tPg0KPiBT
aWduZWQtb2ZmLWJ5OiBBbGVrc2FuZHIgTG9rdGlvbm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGlu
dGVsLmNvbT4NCj4gUmV2aWV3ZWQtYnk6IFNpbW9uIEhvcm1hbiA8aG9ybXNAa2VybmVsLm9yZz4N
Cj4gLS0tDQo+IGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2VfbWFpbi5jIHwgNCAr
Ky0tDQo+IDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQoN
ClRlc3RlZC1ieTogU2luZ2gsIEF5dXNoMVggPCBheXVzaDF4LnNpbmdoQGludGVsLmNvbSA+IChB
IENvbnRpbmdlbnQgd29ya2VyIGF0IEludGVsKQ0K
