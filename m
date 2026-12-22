Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4067F606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 10:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FaNdE5M8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKx+FnJ0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1768460816;
	Tue, 22 Dec 2026 10:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NpYIeWrNUMVW; Tue, 22 Dec 2026 10:28:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 13E0A6085E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797935325;
	b=NLOLgrajbK5urkgXZm4AxmgiMaNRAECsPZfwuL703s+H1vdOSVAm/oAVlrINPrJYqXcA
	 Nhzp8/q+04WzevozqRN00dXiGJ6YSTFdMbVdD5B1xdOoWvz2NyMqE+3nzIH4ylNym30DE
	 pZgnoIGTuM4YLGrtbmJzX3r522NFiusp8MhORqC67Z6V5IMkvKc2hV/ZZYY0TKChYU6tQ
	 GGSbr2IYYzEJLwQYBpH9XGqCgjzkilaCSNRw6JyciwOwiEHNMvzT3SlyEpzRCpyJO0cfG
	 N5JlppuITD2Fq9UpiZ+K029G7bH5d7+tMVuP0V1Vi+bKIlTdiaAQIavA57og+nCSx/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797935325;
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
	bh=nRHY9KzGEOvVZduLLE18oj+6D3o5q2Jpainkto2tGxE=;
	b=KdYCogLaF1b84yGjAXkr5EqD4tEF0aUjVfnzctsaSqCtAV9QzIrKXrQke+jAIt7pGPmt
	 H4XBCvoH+KSHWPpEDr9T/8q/OUHutZ4XeYkaMu/VG/1oX7vD0JvfXHhiBvNZ/YTR6QTCj
	 HB1Zg6Zs/mtM/DpYhuY38mpKn70A6O7yu99nmpNm+JfJLQx6DSy2foXBAXIi6bBiba5Rr
	 Min73uAe7VvHFfMK1vYWBBZLGoP/dBZ8Fe+OxLxO7RGwyqxY5WuPIDOQbtiiEe8F1Ffzd
	 OND4u69OeS9W+ZvCBUh8dj6PlmPpS1PtLWdSz5Bfsnejnyr+sNy0FQu8er5EB+ufrhw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797935325;
	bh=nRHY9KzGEOvVZduLLE18oj+6D3o5q2Jpainkto2tGxE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FaNdE5M8aZJCa6STSBniadQ2gANhNxL3C7//0FyodLcwF1Nhc4YCf1rXmON/aVdlL
	 m0YaKGBKiaVXc0yoCAgrQAPfvEDL+LwaRT83dr2vjUjTNEiWlXQVwAJcphsCpHhoPN
	 4NXrmdLz0cAcn47VDDZUWLmK7MOVMt/8BSPrMD2ZxgboNkzOtb77xXlF6CqKDBEtrZ
	 7NWAoT3CQ+2qdxU4nB6JFhn3uIgd7BVkImg8bCPGjfGwugoeZHmS/kPWiYK4nPVpdU
	 XNtyRSvN4P2JtcnrkmW3/IPHgV51AslU25yugvsq7jMdlcDdXYPRx8F/aXlD05ny3Z
	 RMFlPyHbxc38A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13E0A6085E;
	Tue, 22 Dec 2026 10:28:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EFD55105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:28:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E11E240201
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:28:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dG6RSNEwXa8p for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 10:28:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8D46A4013B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=RKx+FnJ0
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8D46A4013B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797935322; x=1829471322;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nRHY9KzGEOvVZduLLE18oj+6D3o5q2Jpainkto2tGxE=;
 b=RKx+FnJ0ai+k3pzB+6mXsAlzd1rgtwp7GEaEjiXwzEzJNQah0naDMz72
 o/dMNVG/Fx3bcGqdljMy1D9XQiw8I8xeoW51fQsSz1FJ17yduRXAM+7lR
 O86MY4ANvM6TBqJBYNyi6vS31dWhfGFo7brBG9eOXGt9jGrJex7PsUK/k
 JJfUzUaLfWEOtGOVCVxkxMT8AcyHoOcc5o4tUSkqG3JGHZY6hyLVYe6od
 +Hbz/4xFn/pZcbO2FJSoxO2HLuNPGo2Lt6q7d6BxFfg/goqeOFew8Uvvn
 akoPk3NKN7fdpmU5aFMog1AczsLDvyuamJ6+2fJff9APt6yskxrhCu6nZ A==;
X-CSE-ConnectionGUID: LbOJ6Y7MRQyRBi++gPsPzQ==
X-CSE-MsgGUID: lrycpk6DT3Of/XX/y+mjZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6925817"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6925817"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:28:40 -0800
X-CSE-ConnectionGUID: icwSNlrdQQO1+8/Ck3rYhg==
X-CSE-MsgGUID: zomWzNI1Q5aFmVNDzucl9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19735185"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:28:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:28:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:28:39 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.28) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:28:37 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by MW3PR11MB4521.namprd11.prod.outlook.com (2603:10b6:303:55::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 10:28:35 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:28:34 +0000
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
Thread-Index: AQHdj09NH8ubEbVay0WGLVenakFKXrdkQW+AgAF0AVCAAD7zAIABSUSwgABQvoCAAVDccA==
Date: Tue, 22 Dec 2026 10:28:34 +0000
Message-ID: <SA1PR11MB66133300082F7FF6640C90568458A@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-4-konstantin.ilichev@intel.com>
 <e77687bc-f333-4342-b85c-39e63071d8f3@linux.dev>
 <SA1PR11MB661319739B937FA03773A914845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
 <b4eef4e6-b7b3-447c-993c-1dfd6d95cb8a@linux.dev>
 <SA1PR11MB6613A80BF988B7468AA1C8D884592@SA1PR11MB6613.namprd11.prod.outlook.com>
 <44582a1f-2710-4b6b-9bab-b9f19d5b44b8@linux.dev>
In-Reply-To: <44582a1f-2710-4b6b-9bab-b9f19d5b44b8@linux.dev>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|MW3PR11MB4521:EE_
x-ms-office365-filtering-correlation-id: 6c3a60cf-6048-4852-88d0-08df60165568
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|38070700021|261021121427099003|261022075727099003|261026121527099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: C6DZ7Q1XQdCMILAZymVU3Bt9xWeP0eRMg/xezE8n4/KRv3P1KjJooL1g7WkJi5pHj7LxqUveB884JFx2i7CQn54Syb3LXtjopedI6cu95w4lfvjZy5adLC4y6src/vW1ReOt+Ib1D/W0vRCTAiivfO1S0IE0wAx1KFZx71ZvDX3gbys9/VTnt3C/av03RX/TYSjy8wRNGRt5OZ9JWlzzDAP8ZlqaZIQZ7j4XFUHXG3W1zlLKn3Jone+orDuYwkUw/p5zRyC/Jgjv/WzajffGvDmjFKwEKGLWKHDPz77/+SD7d3VPA2DR3ZsMcSXXfOxW9wnRyfLOhcgriWv0T3WUlXzuL6sKIDA/RXgOCA7liaaSFmkqVkM74T/sDnrkuzreIetlYCiAUb1J0sY+vw5k3vqVbaz42COUPjY+qyZ9KB6Ftoso2ddzmqNyloNljD0IrdNP9gsMUlHjL47ZXDvhmahEvWUxsptjljOlMsYoNz/oIA+87NrpCohvl561/h4o+AbmLyhdvhVU3ldkIwgqsii7QS9unWbva3reKTPRn2+5XdkOuNxlhUurjhj5O5iy2m6ByMcMcyvHS0KXpfE7xhfEdcGD+jGQOm/KlhZH2wgY+cn5HqUTUoJ7c0Ca2NPmhl1/VV1oSwa58DNMuaRCCUX+1mzWfHOmiI0UZpcH3XkFrOVOWnMNVQ+N2Ui1IgmmMP7mRsuFl14pLONDSqzFgkLysBG1NTUmpJSGpakUIYg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(38070700021)(261021121427099003)(261022075727099003)(261026121527099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amc2QjAzd1gxdURxVG5MOHY1YXFrMGNJZjM5MGJpSUVURmEwK3pFYm9RaWw5?=
 =?utf-8?B?c0Jsdi93djNkRFIyWk5TbzdGdjZNYXI3OUs0Ylp0OFJISGxEZUN3TEJkVzlU?=
 =?utf-8?B?dVRUUEhEbGIzeWtzK2VJM3UzYWs3UG9uUlVodUhFV0tIYjVRSTZydW4rZXFG?=
 =?utf-8?B?cEdOM1NhbzlWQjBCN2pVbG9oWERMZWlqUkVEU3BvV2N5R1h2OStydGNjaFdo?=
 =?utf-8?B?RXhpdWZXMnVPbisyK1NlbnFjVlpQd1VIRDZROUs5enFYcXYvQlorT3ZoUHYw?=
 =?utf-8?B?akhJeG01Q1Y2M1hjbmFvWjFRVTFEV3NmTis1eFJURUhyakUxbGZGMTJGYW5o?=
 =?utf-8?B?M2NJcjFWQ0xuenlrV3dlYVFOM0xoNDR0aEdQMVpHRmVrTWowbzVSOEY0TWl4?=
 =?utf-8?B?YkhQWW5PZnV1TmMzczJaRmZQUWdVajBUaWVja3hlcnRZd3J0WkVrR3FuVXJT?=
 =?utf-8?B?Z0NUZzJvVmdSZGE2VnkvRHE0SDFPRFk3amFlQ3d5UkpDdGtFbmc0Q0UxT2p2?=
 =?utf-8?B?a3BZZzAvVGpTNVQ2MzEycFlUWmtiTDRJOHhjUWtKNFJSTjRHbzhqU3dCYWhC?=
 =?utf-8?B?NUdGSUFUS1FpUldacEpjYmNJM1lOenFhSWV4ZnNLeUE0Yzc5WXk5WjZDeG41?=
 =?utf-8?B?bHpFcjQrMm8va2FNOFpvdHVzZkZRZ0Y3cTVva0tiRjhMc0cxWmdVRCtYNUVP?=
 =?utf-8?B?UndFdkZUeFRWUmtiRkEwM3Byb2pQM3duMnBnTnNrVVFobi9ZQWR6VjBrdG9k?=
 =?utf-8?B?MVJXR09GK29KQnNWaTAvakpYcWlBdWpxSFJNWU9XSWE4VGdwUlZ4MG1oaHhR?=
 =?utf-8?B?SHlZUndwUkFiMC91VGR6OSt0dHc5KzIwdzhZTktiRm8vekV0OEl3VUcxVERP?=
 =?utf-8?B?Zm9Yb1lPZTg5L09TdHpvaXBsOGg0L1JGOG1zNDNMQUw3dk41ZHB2bW1SYW5H?=
 =?utf-8?B?VnJnd0hrUFI2azV1RHd3V3dpTjVMQ0JxdlNlZG1qS2RJWHVQaFZ2VjJWa3I3?=
 =?utf-8?B?YlBRelQ1elNuV0tobEU3dGEzdDhtRDRKR1RJelR0VnEybXp4WlFwSzJ2Vngy?=
 =?utf-8?B?ZFprK2NnUHFTMUh5ajFUM3dQdTcxZ0ZSd1U4SkdZYmF2d1p0VW1GTGk1MGVn?=
 =?utf-8?B?YlNGSW9KbDdoNk5tdndmR003dHZDektpUzZxdDJtQXRtZmROSDF6c00rOU5t?=
 =?utf-8?B?UU15UU5YZmMrSXIyV3NvNUlHV1d0ZWx6TTN2RSswalRtS2VIeTdiNUJVdFNw?=
 =?utf-8?B?ajd6d0ZPenViZnV1QkV3OUFvemhyUWpER1FDdENIeDUwakgyWXhFak5QSVl4?=
 =?utf-8?B?WlppUTV3S3l3Q0o0cHBFcG9sR2pSZ25UY0MrR3U5dUNrZFh6QThaYzVPaEh2?=
 =?utf-8?B?VjV4YkhFWHlTVzZ0Z3NUS0FydjJIYVUrZ0pxMkUrcnRiVzJXaS84eCtxc3M1?=
 =?utf-8?B?RG0wSlJZRkRPTnpRWCt6cUY2YnRSL2NQU2JLWU9jV21mWGNRN25QWjFTd1Fv?=
 =?utf-8?B?NWFWSHFiNHptZm1rTTlDMHFmNEcvd2dxaHExNWRoVnJUSkNyQkk1V1QxdlZy?=
 =?utf-8?B?SEg0Sno0bmxKb1cyT2JqYkIvdkhNcy9ZdzRWS2xOQ1h6UWJSeFZHQStac3Zu?=
 =?utf-8?B?bjVUNnhUWlo3WFV6OGlyMkEwVHRyL3NZWFhkOUFJNE9RT1BIQXZUTDFzNE45?=
 =?utf-8?B?Q1pXbGZiRTVReXVKZm0rdms5dHVrbGFxRzhBbm81TmVlT3c5TXZJY3NYNFk1?=
 =?utf-8?B?T3JiS0Y5TVVYc1AzQTFxSXFEVWdGQ2FlSW94bzlMaGJVRTdyZndZVTZLajJl?=
 =?utf-8?B?SWpIUmxvbTdzcHo2YVc0eHlrM2FHQzFzY1lvV2k4b2tJd1pzakJIeFdlbVV5?=
 =?utf-8?B?Y3p3Qyt4RCtDc2w4Y2JLRm9GMlE0U0g3cUdxSnV0Q0RybjBWeUZ2WWNkcTZ3?=
 =?utf-8?B?TFNsUzhiOU0yZUxVSzNScHQ5WkNlcSszWkV6djFOQjl6UnVHb3ZJcHlGNlRk?=
 =?utf-8?B?Q3JsN3NPekk0eTZYMFFSN2tsVkxKOFFxaHd6emVBK2RFYXJnbUlYVzR4OWU3?=
 =?utf-8?B?dXlGK3doSDV0M0VBSE9kaldQNEhhQjc5b2xjL0VhR2k0S3pzam9FYlZNYzdj?=
 =?utf-8?B?VzVBbHE5TytBQUN4UVp4Wm5vVjk0K2lrbVp1d1RVbmNsM1BjNzNVYWVnZnYy?=
 =?utf-8?B?cmIvdzdLb2xkbzd6REpOOG5DVm00aTArNjFTM0lrUm9tL2M0MmFES0tQeUVK?=
 =?utf-8?B?TzlyNWFxSHBOYnpyampIUnZVL3NtK0h5SGd3VHJMUXRWQ0dtbVNsN3NuVWta?=
 =?utf-8?B?eWJLaUlubm9vTm44VHdBaGwvR05Jd2RXZkNlblJ5ckIyNlFUUEhKZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dt2/nKVpvh7BB0YV7+tjOjE6vVqqZWYyQmTTTlUPW/udbx/tzZxKgzxiuYhK3HLdpyRCOqk/l5r9EVCimw1664+wqQZvFIhA5Eyb4isPrYTwFOtS7PrUMebH5zSI60YhNiineV3NWc+wL7keVNav63QPLfSuOE/XBw682PDLOIln0SatmBV9KxgwPE74bGfKvl6q7NLqUWoDVza60hz5ZvUz/4ynEnlWiXyWlQfqAl/MaTG++HPvmryuqw0o5h7liHyFHflSpil+1wdvv+b2S5h0XLpfQ/+xbUMU2gw8uvDXqHH5lcUuO0cPUr5ylFY7WEVw60WYBuKNzRkVCBYfsQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c3a60cf-6048-4852-88d0-08df60165568
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 10:28:34.7786 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Z//UsedDvplqyi1u++FocZUne0f2QCeprAVXAJMsIboFJXzP5xEx6xa0NXdB96+hwEGz4KM/1fH0A/AVs+LxGUWgj7hI25PPhW9K7bHECw0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4521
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+ID4+Pj4+IFRoZSBQVFAgYXV4aWxpYXJ5IHdvcmtlciBjYW4gcmVhZCB0aGUgUEhDIGJlZm9y
ZSBhIHNldHRpbWUgb3INCj4gPj4+Pj4gYWRqdGltZSBvcGVyYXRpb24gYW5kIHB1Ymxpc2ggdGhh
dCB2YWx1ZSBhZnRlciB0aGUgb3BlcmF0aW9uIGhhcw0KPiA+Pj4+PiBjaGFuZ2VkIHRoZSBjbG9j
ayBhbmQgcmVmcmVzaGVkIHRoZSBjYWNoZS4gVGhlIG9sZCB2YWx1ZSBpcyB0aGVuDQo+ID4+Pj4+
IHB1Ymxpc2hlZCBpbiB0aGUgYWRhcHRlciBjYWNoZSB3aXRoIGEgcmVjZW50IGppZmZpZXMgdmFs
dWUgYW5kDQo+ID4+Pj4+IHByb3BhZ2F0ZWQgdG8NCj4gPj4gUnggcXVldWVzLg0KPiA+Pj4+Pg0K
PiA+Pj4+PiBUeCBhbmQgUnggdGltZXN0YW1wIGV4dGVuc2lvbiB1c2VzIHRoZSBjYWNoZWQgUEhD
IHRpbWUgdG8NCj4gPj4+Pj4gcmVjb25zdHJ1Y3QgNjQtYml0IHRpbWVzdGFtcHMgZnJvbSAzMi1i
aXQgaGFyZHdhcmUgdmFsdWVzLiBJZiB0aGUNCj4gPj4+Pj4gY2FjaGVkIHRpbWUgaXMgbW9yZSB0
aGFuIGFwcHJveGltYXRlbHkgMi4xNDcgc2Vjb25kcyBmcm9tIHRoZQ0KPiA+Pj4+PiBjYXB0dXJl
ZCB0aW1lc3RhbXAsIHRoZSBleHRlbnNpb24gY2FuIHNlbGVjdCB0aGUgd3JvbmcgMzItYml0IHdy
YXAuDQo+ID4+Pj4+IFRoZSBUeCBmcmVzaG5lc3MgY2hlY2sgY2FuIGFjY2VwdCB0aGUgc3RhbGUg
dmFsdWUgYmVjYXVzZSBpdHMNCj4gPj4+Pj4gamlmZmllcyB2YWx1ZQ0KPiA+PiB3YXMganVzdCB1
cGRhdGVkLg0KPiA+Pj4+Pg0KPiA+Pj4+PiBTZXJpYWxpemUgY2xvY2sgY2hhbmdlcyBhbmQgY2Fj
aGUgdXBkYXRlcyB3aXRoIGEgbXV0ZXgsIHdoaWNoIGNhbg0KPiA+Pj4+PiBiZSBoZWxkIGFjcm9z
cyBtYWlsYm94IG9wZXJhdGlvbnMuIEhvbGQgaXQgYWNyb3NzIGJvdGggdGhlIFBIQw0KPiA+Pj4+
PiByZWFkIGFuZCB0aGUgY2FjaGUgcHVibGljYXRpb24gc28gdGhhdCBhbiBvbGRlciByZWFkIGNh
bm5vdA0KPiA+Pj4+PiBvdmVyd3JpdGUgYSBuZXdlciBjYWNoZSB1cGRhdGUuIFVzZSBhIHNlcGFy
YXRlIHNwaW5sb2NrIHRvIHB1Ymxpc2gNCj4gPj4+Pj4gYW5kIHJlYWQgdGhlIFR4IGNhY2hlZCBQ
SEMgdGltZSBhbmQgamlmZmllcyBhcyBhIGNvbnNpc3RlbnQgcGFpcg0KPiA+Pj4+PiB3aXRob3V0
IHdhaXRpbmcgZm9yIHRoZSBtYWlsYm94IHVuZGVyIHRoYXQgbG9jay4NCj4gPj4+Pj4NCj4gPj4+
Pj4gQSBzbG93IHNldHRpbWUgb3IgYWRqdGltZSBtYWlsYm94IHRyYW5zYWN0aW9uIGNhbiBkZWxh
eSB0aGUNCj4gPj4+Pj4gcGVyaW9kaWMgcmVmcmVzaCBldmVuIHdoZW4gUEhDIHJlYWRzIHVzZSBN
TUlPLiBUaGUgZGVzaWduIHJlbGllcw0KPiA+Pj4+PiBvbiB0aW1lbHkgY29udHJvbC1wbGFuZSBy
ZXBsaWVzOiBhIHByb2xvbmdlZCBzdGFsbCBjYW4gY2F1c2UgVHgNCj4gPj4+Pj4gdGltZXN0YW1w
cyB0byBiZSBkaXNjYXJkZWQgYW5kIFJ4IHRpbWVzdGFtcHMgdG8gYmUgZXh0ZW5kZWQgZnJvbSBh
DQo+IHN0YWxlIGNhY2hlLg0KPiA+Pj4+Pg0KPiA+Pj4+PiBUaGlzIGRvZXMgbm90IHN5bmNocm9u
aXplIHBhY2tldCB0aW1lc3RhbXAgY2FwdHVyZSB3aXRoIGNsb2NrDQo+ID4+Pj4+IGNoYW5nZXMg
b3IgY2hhbmdlIHRoZSBoYW5kbGluZyBvZiBzbG93IG9yIGZhaWxlZCBQSEMgcmVhZHMgb3INCj4g
Pj4+Pj4gbG9ja2xlc3MgcGVyLXF1ZXVlIFJ4IGNhY2hlIGFjY2Vzcy4NCj4gPj4+Pj4NCj4gPj4+
Pj4gVGhlIGlzc3VlIHdhcyBpZGVudGlmaWVkIGJ5IEdpdEh1YiBDb3BpbG90IHRocm91Z2ggQUkt
YXNzaXN0ZWQNCj4gPj4+Pj4gc3RhdGljIGNvZGUgYW5hbHlzaXMuIEl0IGhhcyBub3QgYmVlbiBv
YnNlcnZlZCBvbiBoYXJkd2FyZSwgYW5kDQo+ID4+Pj4+IHRoZSBmaXggaGFzIG5vdCBiZWVuIHRl
c3RlZCBvbiByZWFsIGhhcmR3YXJlLg0KPiA+Pj4+Pg0KPiA+Pj4+PiBGaXhlczogMWE0OWNmODE0
ZmUxICgiaWRwZjogYWRkIFR4IHRpbWVzdGFtcCBmbG93cyIpDQo+ID4+Pj4+IFNpZ25lZC1vZmYt
Ynk6IEtvbnN0YW50aW4gSWxpY2hldiA8a29uc3RhbnRpbi5pbGljaGV2QGludGVsLmNvbT4NCj4g
Pj4+Pj4gLS0tDQo+ID4+Pj4+ICAgICBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lk
cGZfcHRwLmMgfCA4MyArKysrKysrKysrKysrKysrKystLS0NCj4gLQ0KPiA+Pj4+PiAgICAgZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi9pZHBmX3B0cC5oIHwgIDQgKysNCj4gPj4+Pj4g
ICAgIDIgZmlsZXMgY2hhbmdlZCwgNzMgaW5zZXJ0aW9ucygrKSwgMTQgZGVsZXRpb25zKC0pDQo+
ID4+Pj4NCj4gPj4+PiBbLi4uXQ0KPiA+Pj4+DQo+ID4+Pj4+IEBAIC0zODIsOCArMzg2LDEwIEBA
IHN0YXRpYyBpbnQNCj4gPj4+Pj4gaWRwZl9wdHBfdXBkYXRlX2NhY2hlZF9waGN0aW1lKHN0cnVj
dA0KPiA+Pj4+IGlkcGZfYWRhcHRlciAqYWRhcHRlcikNCj4gPj4+Pj4gICAgIAkgKiBUaGVzZSB2
YWx1ZXMgYXJlIHVzZWQgdG8gZXh0ZW5kIFR4IHRpbWVzdGFtcCB2YWx1ZXMgdG8gNjQgYml0DQo+
ID4+Pj4+ICAgICAJICogZXhwZWN0ZWQgYnkgdGhlIHN0YWNrLg0KPiA+Pj4+PiAgICAgCSAqLw0K
PiA+Pj4+PiAtCVdSSVRFX09OQ0UoYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX3RpbWUsIHN5c3Rp
bWUpOw0KPiA+Pj4+PiAtCVdSSVRFX09OQ0UoYWRhcHRlci0+cHRwLT5jYWNoZWRfcGhjX2ppZmZp
ZXMsIGppZmZpZXMpOw0KPiA+Pj4+PiArCXNwaW5fbG9ja19iaCgmYWRhcHRlci0+cHRwLT5jYWNo
ZWRfcGhjX3NuYXBzaG90X2xvY2spOw0KPiA+Pj4+PiArCWFkYXB0ZXItPnB0cC0+Y2FjaGVkX3Bo
Y190aW1lID0gc3lzdGltZTsNCj4gPj4+Pj4gKwlhZGFwdGVyLT5wdHAtPmNhY2hlZF9waGNfamlm
ZmllcyA9IGppZmZpZXM7DQo+ID4+Pj4+ICsJc3Bpbl91bmxvY2tfYmgoJmFkYXB0ZXItPnB0cC0+
Y2FjaGVkX3BoY19zbmFwc2hvdF9sb2NrKTsNCj4gPj4+Pj4NCj4gPj4+Pj4gICAgIAlpZHBmX2Zv
cl9lYWNoX3Zwb3J0KGFkYXB0ZXIsIHZwb3J0KSB7DQo+ID4+Pj4+ICAgICAJCXN0cnVjdCBpZHBm
X3FfdmVjX3JzcmMgKnJzcmM7DQo+ID4+Pj4NCj4gPj4+PiBbLi4uXQ0KPiA+Pj4+DQo+ID4+Pj4+
IEBAIC02MjUsMTAgKzY2NiwxNiBAQCB1NjQgaWRwZl9wdHBfdHN0YW1wX2V4dGVuZF8zMmJfdG9f
NjRiKHU2NA0KPiA+Pj4+IGNhY2hlZF9waGNfdGltZSwgdTMyIGluX3RpbWVzdGFtcCkNCj4gPj4+
Pj4gICAgICAqLw0KPiA+Pj4+PiAgICAgdTY0IGlkcGZfcHRwX2V4dGVuZF90cyhzdHJ1Y3QgaWRw
Zl92cG9ydCAqdnBvcnQsIHU2NCBpbl90c3RhbXApDQo+ID4+Pj4+ICAgICB7DQo+ID4+Pj4+ICsJ
dW5zaWduZWQgbG9uZyBjYWNoZWRfcGhjX2ppZmZpZXMsIGRpc2NhcmRfdGltZTsNCj4gPj4+Pj4g
ICAgIAlzdHJ1Y3QgaWRwZl9wdHAgKnB0cCA9IHZwb3J0LT5hZGFwdGVyLT5wdHA7DQo+ID4+Pj4+
IC0JdW5zaWduZWQgbG9uZyBkaXNjYXJkX3RpbWU7DQo+ID4+Pj4+ICsJdTY0IGNhY2hlZF9waGNf
dGltZTsNCj4gPj4+Pj4gKw0KPiA+Pj4+PiArCXNwaW5fbG9jaygmcHRwLT5jYWNoZWRfcGhjX3Nu
YXBzaG90X2xvY2spOw0KPiA+Pj4+PiArCWNhY2hlZF9waGNfdGltZSA9IHB0cC0+Y2FjaGVkX3Bo
Y190aW1lOw0KPiA+Pj4+PiArCWNhY2hlZF9waGNfamlmZmllcyA9IHB0cC0+Y2FjaGVkX3BoY19q
aWZmaWVzOw0KPiA+Pj4+PiArCXNwaW5fdW5sb2NrKCZwdHAtPmNhY2hlZF9waGNfc25hcHNob3Rf
bG9jayk7DQo+ID4+Pj4NCj4gPj4+PiBzbyBub3cgZXZlcnkgdHhxIHdvcmtlciB3aWxsIGZpZ2h0
IGZvciBhIGFkYXB0ZXItd2lkZSBzcGluIGxvY2sgcGVyDQo+ID4+Pj4gZWFjaCBUWCB0aW1lc3Rh
bXA/IHRoaXMgbG9jayB3aWxsIGJlIGNvbnRlbmRlZCBvbiBhbnkgbWVhbmluZ2Z1bA0KPiA+Pj4+
IGFtb3VudCBvZg0KPiA+PiB0cmFmZmljLg0KPiA+Pj4+IHBsZWFzZSwgY29uc2lkZXIgdXNpbmcg
c2VxbG9jayB0byBub3Qgc3RhcnZlIHJlYWRlcnMuDQo+ID4+Pg0KPiA+Pj4gVGhhbmsgeW91IGZv
ciB0aGUgcmV2aWV3ISBJIGFncmVlIHRoYXQgYW4gYWRhcHRlci13aWRlIGxvY2sgd291bGQgYmUN
Cj4gPj4+IGNvbmNlcm5pbmcgaWYgdGhlIFR4IHF1ZXVlcyB0b29rIGl0IGluZGVwZW5kZW50bHkg
b24gdGhlIGNvbXBsZXRpb24NCj4gPj4+IHBhdGguIEhvd2V2ZXIsIEkgZG9uJ3QgdGhpbmsgdGhh
dCBpcyB0aGUgY2FzZSBmb3IgdGhpcyBwYXRjaC4NCj4gPj4+DQo+ID4+PiBUaGUgb25seSByZWFk
ZXIgaXMgaWRwZl9wdHBfZXh0ZW5kX3RzKCksIHdoaWNoIGlzIGNhbGxlZCB3aGVuIGEgVHgNCj4g
Pj4+IHRpbWVzdGFtcCBtYWlsYm94IHJlc3BvbnNlIGlzIHByb2Nlc3NlZC4gVGhvc2UgcmVzcG9u
c2VzIGFyZSBoYW5kbGVkDQo+ID4+PiBieSB0aGUgYWRhcHRlcidzIG1ieF90YXNrLCByYXRoZXIg
dGhhbiBieSBpbmRpdmlkdWFsIFR4IHF1ZXVlIHdvcmtlcnMuDQo+ID4+PiBDb25zZXF1ZW50bHks
IHRoZSBUeCBxdWV1ZXMgZG8gbm90IGNvbmN1cnJlbnRseSBhY3F1aXJlIHRoaXMgbG9jayB0bw0K
PiA+Pj4gcmVhZCB0aGUgc25hcHNob3QuDQo+ID4+Pg0KPiA+Pj4gVGhlIGxvY2sgcHJvdGVjdHMg
b25seSB0aGUgY29weSBvZiB0aGUgY2FjaGVkIFBIQyB0aW1lIGFuZCBpdHMgamlmZmllcy4NCj4g
Pj4+IEl0IGlzIG5vdCBoZWxkIGFjcm9zcyB0aGUgUEhDIHJlYWQgb3IgYW55IG1haWxib3ggb3Bl
cmF0aW9uLiBJdCBjYW4NCj4gPj4+IHN0aWxsIGNvbnRlbmQgd2l0aCBhIGNhY2hlIHVwZGF0ZSwg
YnV0IHRoZSBwZXJpb2RpYyB1cGRhdGUgcnVucw0KPiA+Pj4gZXZlcnkNCj4gPj4+IDUwMCBtcywg
d2l0aCBhZGRpdGlvbmFsIHVwZGF0ZXMgb24gY2xvY2sgY2hhbmdlcy4gVGhlIGxvY2sgaXMgYWxz
bw0KPiA+Pj4gdGFrZW4gb25seSB3aGVuIHByb2Nlc3NpbmcgYSByZXR1cm5lZCBoYXJkd2FyZSBU
eCB0aW1lc3RhbXAsIG5vdCBmb3INCj4gPj4+IGV2ZXJ5IHRyYW5zbWl0dGVkIHBhY2tldC4NCj4g
Pj4+DQo+ID4+PiBBIHNlcWxvY2sgd291bGQgYWxzbyBiZSBhIHZhbGlkIHdheSB0byByZWFkIHRo
ZSBwYWlyIGNvbnNpc3RlbnRseS4NCj4gPj4+IEdpdmVuIHRoZSBleGlzdGluZyBzZXJpYWxpemF0
aW9uIG9mIHRoZSByZWFkZXJzIGFuZCB0aGUgc2hvcnQNCj4gPj4+IGNyaXRpY2FsIHNlY3Rpb24s
IHRob3VnaCwgSSdkIHByZWZlciB0byBrZWVwIHRoZSBzcGlubG9jayBmb3IgdGhpcw0KPiA+Pj4g
Zml4IHJhdGhlciB0aGFuIGludHJvZHVjZSBhIHJldHJ5IGxvb3AuDQo+ID4+Pg0KPiA+Pj4gV291
bGQgeW91IGJlIE9LIHdpdGgga2VlcGluZyBpdCBhcyBpcz8gUGxlYXNlIGxldCBtZSBrbm93IGlm
IEkNCj4gPj4+IG1pc3NlZCBhbm90aGVyIHBhdGggdGhhdCBjYWxscyBpZHBmX3B0cF9leHRlbmRf
dHMoKSBjb25jdXJyZW50bHkuDQo+ID4+DQo+ID4+IElmIEkgcmVhZCBjb2RlIHByb3Blcmx5LCBp
ZHBmX3B0cF9leHRlbmRfdHMoKSBpcyBjYWxsZWQgaW4gYSBjYWxsYmFjaw0KPiA+PiBmb3IgbWVz
c2FnZSBwcm9jZXNzaW5nLCB0aGUgbWVzc2FnZXMgY2FuIGJlIHNlbnQgYnkgbXVsdGlwbGUgdnBv
cnRzDQo+ID4+IGluIHBhcmFsbGVsLCBiZWNhdXNlIGVhY2ggdnBvcnQgc2V0cyB1cCBpdHMgb3du
IHRzdGFtcF90YXNrLiBEbyBhbGwNCj4gPj4gdGhlIHJlc3BvbnNlcyBlbmQgdXAgaW4gYSBzaW5n
bGUgbWJ4X3Rhc2sgdGhlbj8gSWYgeWVzLCB3aGF0IGlzIHRoZQ0KPiA+PiBwZXJmb3JtYW5jZSBv
ZiB0aGlzIGRlc2lnbiBpbiB0ZXJtcyBvZiBUeCB0aW1lc3RhbXBzIHBwcz8gSSBiZWxpZXZlDQo+
ID4+IGl0J3MgcXVpdGUgbG93IHdpdGggaHVnZSB2YXJpYW5jZSBpbiBsYXRlbmN5IG9mIGRlbGl2
ZXJpbmcgdGltZXN0YW1wcyBiYWNrIHRvDQo+IHNvY2tldCdzIHF1ZXVlLi4uDQo+ID4NCj4gPiBZ
ZXMsIHRoYXQncyBjb3JyZWN0LiBFYWNoIHZwb3J0IGhhcyBpdHMgb3duIHRzdGFtcF90YXNrIGFu
ZCBjYW4NCj4gPiBpbml0aWF0ZSByZXF1ZXN0cyBpbmRlcGVuZGVudGx5LCBidXQgdGhlIHJlc3Bv
bnNlcyBmb3IgYSBnaXZlbiBhZGFwdGVyDQo+ID4gYXJlIHByb2Nlc3NlZCBieSBpdHMgc2luZ2xl
IG1ieF90YXNrLiBUaGUgdGltZXN0YW1wIGNhbGxiYWNrIHJ1bnMgYXMNCj4gPiBwYXJ0IG9mIHRo
YXQgbWFpbGJveCBwcm9jZXNzaW5nLCBzbyB0aGUgdnBvcnQgdGFza3MgZG8gbm90DQo+ID4gY29u
Y3VycmVudGx5IGNhbGwgaWRwZl9wdHBfZXh0ZW5kX3RzKCkuDQo+ID4NCj4gPiBUaGUgbWFpbGJv
eCByb3VuZCB0cmlwIGFuZCBzZXJpYWxpemVkIHJlc3BvbnNlIHByb2Nlc3NpbmcgY2FuIGluZGVl
ZA0KPiA+IGxpbWl0IHRoZSBUeCB0aW1lc3RhbXAgcmF0ZSBhbmQgaW50cm9kdWNlIHZhcmlhYmls
aXR5IGluIGRlbGl2ZXJ5DQo+ID4gbGF0ZW5jeS4gVGhlIHJhdGUgYW5kIGxhdGVuY3kgZGVwZW5k
IG9uIGZhY3RvcnMgaW5jbHVkaW5nDQo+ID4gY29udHJvbC1wbGFuZSByZXNwb25zZSB0aW1lLCBi
YXRjaGluZywgd29ya3F1ZXVlIHNjaGVkdWxpbmcgYW5kIHRoZQ0KPiA+IG51bWJlciBvZiBhdmFp
bGFibGUgdGltZXN0YW1wIGxhdGNoZXMuDQo+ID4NCj4gPiBUaGlzIHBhdGNoIGRvZXMgbm90IGNo
YW5nZSB0aGUgZXhpc3RpbmcgbWFpbGJveCBwcm9jZXNzaW5nLiBJdCBhZGRzIGENCj4gPiBsb2Nr
IG9ubHkgYXJvdW5kIHRoZSBjb3B5IG9mIHRoZSBjYWNoZWQgUEhDIHRpbWUgYW5kIGl0cyBqaWZm
aWVzLiBUaGUNCj4gPiBsb2NrIGlzIG5vdCBoZWxkIGFjcm9zcyBhIG1haWxib3ggb3BlcmF0aW9u
LiBTaW5jZSB0aGUgdGltZXN0YW1wDQo+ID4gcmVhZGVycyBhcmUgYWxyZWFkeSBzZXJpYWxpemVk
IGluIHRoZSBjdXJyZW50IHBhdGgsIEknZCBwcmVmZXIgdG8ga2VlcA0KPiA+IHRoZSBzcGlubG9j
ayBmb3IgdGhpcyBjb3JyZWN0bmVzcyBmaXguDQo+IE9rLCBiYXNpY2FsbHkgc3BpbmxvY2sgY292
ZXJzIHR3byB1NjQgd3JpdGVzIGFuZCByZWFkcywgYnV0IGl0IGFkZHMgNC1ieXRlcw0KPiBzdHJ1
Y3R1cmUgb24gYSBkaWZmZXJlbnQgY2FjaGVsaW5lLiBMZXQncyBjb21iaW5lIHNwaW5sb2NrIGFu
ZCBjYWNoZWQgdmFsdWVzIG9uDQo+IHRoZSBzYW1lIGNhY2hlIGxpbmU6DQo+IA0KPiBzdHJ1Y3Qg
aWRwZl9wdHAgew0KPiAgICAgICAgICBzdHJ1Y3QgcHRwX2Nsb2NrX2luZm8gICAgICBpbmZvOyAg
ICAgICAgICAgICAgICAgLyogICAgIDAgICAyMDggKi8NCj4gDQo+ICAgICAgICAgIC8qIFhYWCBs
YXN0IHN0cnVjdCBoYXMgMSBob2xlICovDQo+IA0KPiAgICAgICAgICAvKiAtLS0gY2FjaGVsaW5l
IDMgYm91bmRhcnkgKDE5MiBieXRlcykgd2FzIDE2IGJ5dGVzIGFnbyAtLS0gKi8NCj4gICAgICAg
ICAgc3RydWN0IHB0cF9jbG9jayAqICAgICAgICAgY2xvY2s7ICAgICAgICAgICAgICAgIC8qICAg
MjA4ICAgICA4ICovDQo+ICAgICAgICAgIHN0cnVjdCBpZHBmX2FkYXB0ZXIgKiAgICAgIGFkYXB0
ZXI7ICAgICAgICAgICAgICAvKiAgIDIxNiAgICAgOCAqLw0KPiAgICAgICAgICB1NjQgICAgICAg
ICAgICAgICAgICAgICAgICBiYXNlX2luY3ZhbDsgICAgICAgICAgLyogICAyMjQgICAgIDggKi8N
Cj4gICAgICAgICAgdTY0ICAgICAgICAgICAgICAgICAgICAgICAgbWF4X2FkajsgICAgICAgICAg
ICAgIC8qICAgMjMyICAgICA4ICovDQo+ICAgICAgICAgIHN0cnVjdCBpZHBmX3B0cF9jbWQgICAg
ICAgIGNtZDsgICAgICAgICAgICAgICAgICAvKiAgIDI0MCAgICAgOCAqLw0KPiAgICAgICAgICB1
NjQgICAgICAgICAgICAgICAgICAgICAgICBjYWNoZWRfcGhjX3RpbWU7ICAgICAgLyogICAyNDgg
ICAgIDggKi8NCj4gICAgICAgICAgLyogLS0tIGNhY2hlbGluZSA0IGJvdW5kYXJ5ICgyNTYgYnl0
ZXMpIC0tLSAqLw0KPiAgICAgICAgICBsb25nIHVuc2lnbmVkIGludCAgICAgICAgICBjYWNoZWRf
cGhjX2ppZmZpZXM7ICAgLyogICAyNTYgICAgIDggKi8NCj4gICAgICAgICAgc3RydWN0IG11dGV4
ICAgICAgICAgICAgICAgY2FjaGVkX3BoY191cGRhdGVfbG9jaw0KPiBfX2F0dHJpYnV0ZV9fKChf
X2FsaWduZWRfXyg4KSkpOyAvKiAgIDI2NCAgICAyNCAqLw0KPiAgICAgICAgICBzcGlubG9ja190
ICAgICAgICAgICAgICAgICBjYWNoZWRfcGhjX3NuYXBzaG90X2xvY2sNCj4gX19hdHRyaWJ1dGVf
XygoX19hbGlnbmVkX18oNCkpKTsgLyogICAyODggICAgIDQgKi8NCj4gDQo+ICAgICAgICAgIC8q
IFhYWCA0IGJ5dGVzIGhvbGUsIHRyeSB0byBwYWNrICovDQo+IA0KPiAgICAgICAgICBzdHJ1Y3Qg
aWRwZl9wdHBfZGV2X2Nsa19yZWdzIGRldl9jbGtfcmVnczsgICAgICAgLyogICAyOTYgICAxMzYg
Ki8NCj4gICAgICAgICAgLyogLS0tIGNhY2hlbGluZSA2IGJvdW5kYXJ5ICgzODQgYnl0ZXMpIHdh
cyA0OCBieXRlcyBhZ28gLS0tICovDQoNClRoYW5rcyBmb3IgdGhlIHN1Z2dlc3Rpb24hIEluIHRo
ZSBsYXlvdXQgeW91IHNob3dlZCwgY2FjaGVkX3BoY190aW1lIGlzIG9uIHRoZSBwcmVjZWRpbmcg
Y2FjaGUgbGluZSwgd2hpbGUgY2FjaGVkX3BoY19qaWZmaWVzIGFuZCB0aGUgc25hcHNob3QgbG9j
ayBhcmUgb24gdGhlIG5leHQgb25lLg0KDQpJ4oCZbGwgbW92ZSBjYWNoZWRfcGhjX3VwZGF0ZV9s
b2NrIGJlZm9yZSB0aGUgc25hcHNob3QgZmllbGRzIGluIHRoZSBuZXh0IHJldmlzaW9uLiBUaGF0
IHdpbGwgcHV0IHRoZSBjYWNoZWQgdGltZSwgamlmZmllcyBhbmQgc25hcHNob3QgbG9jayB0b2dl
dGhlciBvbiB0aGUgc2FtZSBjYWNoZSBsaW5lIGluIHRoZSBjb25maWd1cmF0aW9uIHlvdSBzaG93
ZWQuDQoNClNpbmNlcmVseSwNCktvbnN0YW50aW4NCg0K
