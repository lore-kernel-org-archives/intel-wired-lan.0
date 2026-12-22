Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B09606A33D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 10:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=E+cSFa8w;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c26vzc6s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08B1A605D9;
	Tue, 22 Dec 2026 10:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mmv4Cp-wM5q8; Tue, 22 Dec 2026 10:14:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6897D60860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797934441;
	b=oScedyFH0Arrcu0lnR8cxL25MxPh3tOneVVl2u1O3l8fivLjmFg4AcPxIh6iKoJfkjxJ
	 aFlTIbhwh7s98z1AM4FLnI6GqIc+hRxIarCck+fsNwX9PrLfsZCtyMTHKnu5IUkOj0etQ
	 QoqwvLVCYzyzUvUOleCXGyCZtbdreNehhd0Bd/u8jsaHqaF8eEZsXVrJfgQZtDnA9QaKD
	 g75Gb7k4ooqt+juFYTlby699OOs3URZA2Z12/z7FFTyE3UKH432gBR3eLLnxzKV9NPX+C
	 9kDkQCmeYiO1c5w8bxbGJXk7UhOBL7K+ZFWKxy+BEx+PcX9OMUWgagpEl+YHmw6EZFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797934441;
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
	bh=xxfu5tBI1mz5ZAQ3Zek9pc+k6v06z5gidnmZ0qijbkI=;
	b=AeLRsGxFI9lsC5z3+OIOQyhW8OfkN+TR7qjyLMQPUYK2VMidJcgQEZPGYArf+763NXm9
	 HoJtlhXUWRKhOSf25MOlt/dx9nprHk9jws5bVEnR5nx2A+Fu/dKreC2oT82s5FFfYeOfS
	 iCLrEV5ahT4vlmViWAZBo+JlOe34mBhekHgHHTz1RnFT7OCMEj20OUdtetioqJRFpwK1l
	 MeExa+0e2+6bvrhUdy82pV/fj3wKP9dIE9slbdshET+veFQJgrHI3YGyVjjNbrEcZRcMP
	 p+JLQrzYHRPVWJlS8D1fuwFsoPw1hOL3xUNX7ATqucqiCBD7UxzkBTpl28Ea+k+AoQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c26vzc6s;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797934441;
	bh=xxfu5tBI1mz5ZAQ3Zek9pc+k6v06z5gidnmZ0qijbkI=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E+cSFa8wXXUZEAg90WdQK+UoQxSd0LNW+T2oSS6w9KH03FRa2Hm8SL3oOj+/7rzK+
	 QPEvGf5MNMwut0AOUZqnsBdimTnN7GigQgGeE4eBvTDkviUGWN80sft7+T3KUvtGrO
	 jMFv4WMwUytoK7kIOVGVqny5HZQFDAgFjGdJeFENb3asiUP96hdmW6PC7C4yjLue0g
	 OCorxwL/ABTHfVogcfloVUTjy458ulAl+W+bslXHGQr19EMeeR9JeGu96dcNs8NcG/
	 R1pBKcncaKXWD+rmf7kp/sLyPGUlSJdKuQJBI6YTQH35GnLk+ITFcuaXP5yaueXPw+
	 dp0QoOuhxEzhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6897D60860;
	Tue, 22 Dec 2026 10:14:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2547D9DF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:13:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E476660860
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:13:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RnrAwuC9uypN for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 10:13:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E548F605D9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=c26vzc6s
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E548F605D9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797934438; x=1829470438;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xxfu5tBI1mz5ZAQ3Zek9pc+k6v06z5gidnmZ0qijbkI=;
 b=c26vzc6su5qX0Vk1TZkyv3pi2TzeORcM801tX7RxDpEACExjmsF9EO/Q
 Kxcm+SZWXbFEMGfk4dPDvHfg79lyNAKKKB17k6LkjOawYxmxNTtQaAKF/
 AMNBbrmTv+GBIp5Qi2oLDF1G7ACRpAIf46ZSeeAHplPf3dDI072j0SJuj
 DJ+uTSu7kEPy71Se3bykaZxu7/Dp7bm8E1Bz351LD/q9PbFSSFvQ2+Aj4
 ZFVALH0vb2Q6qXTWrkMMWCYbihffmUt8bdCTJ2fAV5zKb1+01DfHL5XTJ
 MValaGSNnLk29TQTClybOf/S10rEyjGD5L1yDju8wtcy0kp2q/dadZJG/ Q==;
X-CSE-ConnectionGUID: XSonbwefSk6pT1Rr54aRNw==
X-CSE-MsgGUID: ShQBQsglRamksWG7p2LTFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7045382"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7045382"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:13:56 -0800
X-CSE-ConnectionGUID: B9Kq7M8nTY+Pbfm6yoHpTA==
X-CSE-MsgGUID: CvMfzQM8TQi1DK6BaVRavA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19098194"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:13:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:13:55 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:13:55 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.44) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:13:55 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by SJ0PR11MB5214.namprd11.prod.outlook.com (2603:10b6:a03:2df::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 10:13:53 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:13:53 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Korba, Przemyslaw"
 <przemyslaw.korba@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Salin, Samuel" <samuel.salin@intel.com>
Subject: RE: [PATCH iwl-net 2/5] idpf: fix stale Tx queue array pointer after
 soft reset
Thread-Topic: [PATCH iwl-net 2/5] idpf: fix stale Tx queue array pointer after
 soft reset
Thread-Index: AQHdj09NBM6ULnZGYkSfcv7s9S++M7dniVCAgAFR4IA=
Date: Tue, 22 Dec 2026 10:13:52 +0000
Message-ID: <SA1PR11MB6613A054DF67A5F47FA4BA9F8458A@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-3-konstantin.ilichev@intel.com>
 <d73350f9-e700-4940-92e5-ecff23017de2@intel.com>
In-Reply-To: <d73350f9-e700-4940-92e5-ecff23017de2@intel.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|SJ0PR11MB5214:EE_
x-ms-office365-filtering-correlation-id: 7cb96550-c9da-4c0e-3d07-08df601447be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|38070700021|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: n1ESKmmzT/VRb5+KzHsKNi9fJrvKZwy+J1AQ2sw549tXRThUo/4EvfMMjA3HKI4Z5wfu38TyAb0KfjGjN0HSiC1uce32BZIMFTnY8tO5BIuMPEJg94NTYrMz2cMjJ7AGI3Hzj0hIBbr6EKs+t5A7mbQ/DplC/SDF+QL3be41GV/xrpcuAy9jN/HGFgrxCG2VGQViaA83Br9w/SNQevwIDyrcEmYp9z0sr9UIhR6U1JgUMjmX4bDVoiEziW7EyV72ZKj1f5pvMtqDSoIkTYR4VTrwFMLMQJN2GCjijZqbWiUoxVCbzYdSX9sBIA21mKv+sqh/jgh+xZCIZ2GjTeoRpubO1/yXJgn2Q3hXGoJ9HWS+tDjgNdsz5AtoUciJG+YFckQUwyByqION4fNhxhKOW4r/ej3pzDACWY97BHaFQu9iR+SgP0tImvLTFv49VStjqymqgOBhXYtOTh7wOCVkZ6BihRoy8IURr9g+AtCReKVfGkcspj8KFf1I53jxihgUls/U3GBDGsrtMK5av/9ah3EB1O5aEZweR7+ijENhMHNNLGtXM2H7eBPrfa3DV3gola170tW+6jtoZIVH3riUTqDYLGZtRE/VsG3G+fn2r1dksUFmgDKkrPVLFrQU1ac/Xx1LmWY/mCykwn7lnzuZjrVNx1JQifl/t1Y3m6SzC9VJBUVxOAqkbLw1Fk7FxkmhWgKzP0xE3uy+7T50uvlpXg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(38070700021)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZlljQmJCUWpyTGpOL1RvazBHSXRnNWlIdHlMOCtjcHdqRDQyOGFuYnUva1Nh?=
 =?utf-8?B?ZFpySUtZdlE5V1A4TzB1cXhOYW9SMVZWQjJzQUNrR05rKytEZ0dzVTRhOEVs?=
 =?utf-8?B?Y2w5QUxQazZKYlYwZHcwREphNTEzN2R3Tjh1c3ZQd291Qnkya1VHZ3A2azFL?=
 =?utf-8?B?UVd2R3RtMDdISGtlSEl2NzBEN0hwblM1S002OC9mTHhwSmIwU0F1a2VVMXZS?=
 =?utf-8?B?c0NPaVBvWG9MSVdia0VmUEl3Z0FadTFXcmw0WHprN1FqdTJ1THhNM2dDRzMv?=
 =?utf-8?B?d1ZMT1Y0My9kSzhsbXgyZkRNZUZwNWpDVnJleGR6Q0YwRVBGVWlzTlN2ZjZl?=
 =?utf-8?B?UThRRzdvaWNjWTYxOFhvMmtXL1JzeW5lN0xQRFU3RjFjKzJSVUNlUURtS2Vx?=
 =?utf-8?B?OHp6VVI2SzF3R1JQMVBhdTR2ZGx3ZUQzcSt3QjZZOWlhc0JFN1Q5ZFo2aW9s?=
 =?utf-8?B?c0x0a003UlE2WlJ6OEdoSnFMdkt1RWFDbzhubG1RUnZXaXFzZ2tHQmE2N2lt?=
 =?utf-8?B?VWhuL0NNSHpJY0kxUFI2TCtKQkVkSi9rZ0IyVC9TL2dna1NQYVo2YVdiMEs5?=
 =?utf-8?B?QVV5eE1HKzF0endZaXIrZ05xUFhPdUxxQVdYOVpIajd1d3VJbnVNZ1ZKWE5O?=
 =?utf-8?B?bWlwQzR1dytwVWlSWEVMOVYwUDhUSDhubnAvcG9HQ3hjYzlxMFFLak1UZjNY?=
 =?utf-8?B?M0c0WTJVL1hiSnR6VnNyd0k0UlgrYkc4a3AwL2dxWW80MXdua2ZidlA2N0d3?=
 =?utf-8?B?N0NTZ1UzSTVadzJXb0hzQSthOXluL3ZxV0tRZk1jL1FCNFFqNE0xZkFjZ1lN?=
 =?utf-8?B?SWhJVlhKSnk5QWxaZTBOMStkVWIxeGJmMnh2Tm5XQ3BIOWpiOUNVbEhpSmlz?=
 =?utf-8?B?bFdMS2Z5TXBsMHg5eFhLZ3cxRUNZaXl3SG00ZlJMdGhGNTR6cXRFZWprZCty?=
 =?utf-8?B?WndXeGhUNWd6aERYTWI1ZXhzRTJxWkp6bWczbWxKTUpxTURyZGNzanFUNlM3?=
 =?utf-8?B?M2k1eGVJREJwVXI5dWVDUlpPR2lKa0tWd2lWNXc4VmdXQ3VjT1lMWm81VTdF?=
 =?utf-8?B?aFdycUlqS0tzc25ZNHZYdDI3MXdmdFoxZFVWUTlxMWd2aXg3NUFJYm5UWG1Z?=
 =?utf-8?B?Mkg0bkE3WE95V1d3NFJzaTFaMVlrc0p0bnJ3ZDBGbDBid2E2STQ3RVdyZmtj?=
 =?utf-8?B?SkFhL2E4RThqNjMwUHltVHNiUUtmS2dsUXBLNVY2NHRSdlkzM2szWTlPY1pp?=
 =?utf-8?B?bG5OSjJRK0tQeENrMXVtSjZCM09ZZXA1ZWVZVTg2Wm5EdmZrakwxWVhMam00?=
 =?utf-8?B?bVB6NmJKSk1hUHFJa1UwZzV3blU5bmQ5TmNHUm9tRnJ6TXVTTGR0bnUwNm0x?=
 =?utf-8?B?aHFQTGJhaVUwVTBIczBqRENSeDJtNzRmOXRIT3ZyMFcyWWNDc3dJY0dOK1pa?=
 =?utf-8?B?OUdvZ0JQV1RxZ2hkRXJwLzJ6allPVHJpSlcxeldISjFYeDhaeE5KdUtRN0hr?=
 =?utf-8?B?eVo3NDA0Uy9MNjQyeWlwUlR1ZjdmR1JqTkR5NmpDZERiOTQzL0dzUEc0Yi9J?=
 =?utf-8?B?SWdCcVpqbTlvWThrbzI4bGI1UmdQV3Bhd2hrSG1OeG5zdVdYMzE4bWs3TS9u?=
 =?utf-8?B?Y2dhWVFLdGU4dzlNNnhITWJmcWVPTjQ2NDlIdFU2Vm12aVN0SUhLQm9oSG8x?=
 =?utf-8?B?MFFmTERVTW5MUGVyeDRPNzRrLzlHS2FLRmo4QnJ4TkZGZmFyM3J4K2VNY0po?=
 =?utf-8?B?bmZucXZKUFNFaTE0bmxsWHVFc1kyOGU0Wm0xYzdWUk1DRHJvYW9rZnNMc2h6?=
 =?utf-8?B?RnhvT3FpS1lpRGx6djBqTUpqNjJ5Nml0VlpxUFpaQU9HK3VMR3NVSU1rNEFR?=
 =?utf-8?B?SDFUczJmSHhzaTRKaW9EOGQ3Q25CSlE1K3QwK0NkeUthSUJ4c1kxOE42blhz?=
 =?utf-8?B?bTM1bExPZ0k5NFhnaGtOL0dhbG03RGNBbW5ma2xXZ0dWM3ErclRDKzgvNmFy?=
 =?utf-8?B?MG5KSWRSTXNzOHN1ZkF2a2ZHdXVGUDFZS3cwSEU5dXBZQ2RSTXlOSUtnSEFo?=
 =?utf-8?B?R25sR0x0cklHTmRldFBjZkFhOVM5MU1pQkdFcHZuUXdKd2k4VFZGSzU5dkF4?=
 =?utf-8?B?N21TakRkU0Nab0hWWUhac0s1Y2hhRU1NNk4zem0zNUcwelpjak5hUVNwTjZ5?=
 =?utf-8?B?QlFWUDZmaHhWWWNwR3ZySGwzM1YvTzBmb3JIZ3JHQU5oekNmYnJMU0hLdHph?=
 =?utf-8?B?NWhBTXBDU21pUUt3L21WNUZDYWM5Z0VMMmV4bXh2eUdiNThFK096WkY0dU9D?=
 =?utf-8?B?RVNHMmhRdVYyQlpNYVdNN0laUmNWLzFzTWpleHVIN1NhTzc0VDlyUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: bzm0rgGz+UvJcoXkWSq7qiNisT3oZmD8Fm+MBLaE5d1USwd2eWVtgxvd2vBGft9M/Zfvf+L5E7JxL4QI3gbNHIvY7IJxoK238j4sMZ6PaanSkoD7qGbEr1uXLSXF4yj2k9mRWr2l/dOqTnALq7Arb8mUmDyv4qdmXRBPnrJZFMbVeiodTr/g4rgKUZAC5jiFz6fEBbP5DaESaALuBfwdwUiUnm6EnNcaQS5xBoCNqFpu2p31I9ELEABLioOkc+P3s0e0CK4XZLhiPIjfRCrmx6TTonqX6ctHcdC97rpwyZMP6/S62XuCJZ5mEiC085yU0yTTdcf/oL4ELcN0bqD/mw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cb96550-c9da-4c0e-3d07-08df601447be
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 10:13:52.8471 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1e8ferRtSa3UxNsTjbKkm3wBAaehKqtb+ZKX24gRYzA/CLq6/UrWlG+DpzVznnnFjCd4zHnSMiGQ3UlQWhsOcIwXRl9JqhC650OwFenWZcQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5214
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+ID4gQEAgLTIxMDQsMTAgKzIxMDQsMTEgQEAgaW50IGlkcGZfaW5pdGlhdGVfc29mdF9yZXNl
dChzdHJ1Y3QgaWRwZl92cG9ydA0KPiAqdnBvcnQsDQo+ID4gIAkJc2V0X2JpdChJRFBGX1ZQT1JU
X0RFTF9RVUVVRVMsIHZwb3J0LT5mbGFncyk7DQo+ID4gIAkJaWRwZl92cG9ydF9zdG9wKHZwb3J0
LCBmYWxzZSk7DQo+ID4NCj4gPiAtCQkvKiBEcm9wIHRoZSBzdGFsZSBwb2ludGVyIGluIHRoZSBj
bG9uZSwgYXMgcnhxX2dycHMgd2FzIGZyZWVkDQo+ID4gLQkJICogYnkgaWRwZl92cG9ydF9zdG9w
KCkuDQo+ID4gKwkJLyogRHJvcCB0aGUgc3RhbGUgcnhxX2dycHMgYW5kIHR4cXMgcG9pbnRlcnMg
ZnJvbSB0aGUgY2xvbmUsDQo+ID4gKwkJICogYXMgdGhleSB3ZXJlIGZyZWVkIGJ5IGlkcGZfdnBv
cnRfc3RvcCgpLg0KPiA+ICAJCSAqLw0KPiA+ICAJCW5ld19yc3JjLT5yeHFfZ3JwcyA9IE5VTEw7
DQo+ID4gKwkJbmV3X3Zwb3J0LT50eHFzID0gTlVMTDsNCj4gPiAgCX0NCj4gPg0KPiA+ICAJZXJy
ID0gaWRwZl9zZW5kX2FkZF9xdWV1ZXNfbXNnKGFkYXB0ZXIsIHZwb3J0X2NvbmZpZywgbmV3X3Jz
cmMsIGRpZmYNCj4gPiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYveGRw
LmMNCj4gPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYveGRwLmMNCj4gPiBpbmRl
eCBjYmNjZDQ1NDY3NjguLmJkMzQyZGUzNWMyZSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9pbnRlbC9pZHBmL3hkcC5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaWRwZi94ZHAuYw0KPiA+IEBAIC0yMDcsNyArMjA3LDcgQEAgdm9pZCBpZHBmX3hk
cHNxc19wdXQoY29uc3Qgc3RydWN0IGlkcGZfdnBvcnQgKnZwb3J0KQ0KPiA+ICAJc3RydWN0IG5l
dF9kZXZpY2UgKmRldjsNCj4gPiAgCXUzMiBzcXM7DQo+ID4NCj4gPiAtCWlmICghaWRwZl94ZHBf
ZW5hYmxlZCh2cG9ydCkpDQo+ID4gKwlpZiAoIWlkcGZfeGRwX2VuYWJsZWQodnBvcnQpIHx8ICF2
cG9ydC0+dHhxcykNCj4gDQo+IEhvdyBpcyB0aGlzIHBvc3NpYmxlPw0KDQppZHBmX3hkcF9lbmFi
bGVkKCkgY2hlY2tzIHdoZXRoZXIgYW4gWERQIHByb2dyYW0gaXMgYXR0YWNoZWQsIG5vdCB3aGV0
aGVyIHRoZSBUeCBxdWV1ZSBhcnJheSBoYXMgYmVlbiBhbGxvY2F0ZWQuDQoNCkZvciBleGFtcGxl
LCB0YWtlIGEgdnBvcnQgdGhhdCB3YXMgcnVubmluZyB3aXRoIFhEUCBhdHRhY2hlZCBhbmQgaGFz
IFhEUCBUeCBxdWV1ZXMuIFN0b3BwaW5nIGl0IGZyZWVzIHZwb3J0LT50eHFzIGFuZCBzZXRzIGl0
IHRvIE5VTEwgYnV0IGRvZXMgbm90IGNsZWFyIHZwb3J0LT54ZHBfcHJvZy4NCg0KT24gdGhlIG5l
eHQgb3BlbiwgaWRwZl92cG9ydF9xdWV1ZXNfYWxsb2MoKSBhbGxvY2F0ZXMgdGhlIHF1ZXVlIGdy
b3VwcyBiZWZvcmUgYWxsb2NhdGluZyB2cG9ydC0+dHhxcy4gSWYgZWl0aGVyIGFsbG9jYXRpb24g
ZmFpbHMsIGl0cyBlcnJvciBwYXRoIGNhbGxzIGlkcGZfdnBvcnRfcXVldWVzX3JlbCgpLCB3aGlj
aCBjYWxscyBpZHBmX3hkcHNxc19wdXQoKS4gQXQgdGhhdCBwb2ludCBYRFAgaXMgc3RpbGwgZW5h
YmxlZCwgYnV0IHZwb3J0LT50eHFzIGlzIE5VTEwuDQoNClRoZSBjaGVjayBpcyB0aGVyZWZvcmUg
bmVlZGVkIGluZGVwZW5kZW50bHkgb2YgdGhlIHN0YWxlLXBvaW50ZXIgZml4IGluIHRoZSBzb2Z0
LXJlc2V0IHBhdGguDQoNClNpbmNlcmVseSwNCktvbnN0YW50aW4NCg0K
