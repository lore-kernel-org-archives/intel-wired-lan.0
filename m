Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD391606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 10:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zAvrhAnB;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPPTb/As
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AC8C40D71;
	Fri, 18 Dec 2026 10:48:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w3-ban3VfwF7; Fri, 18 Dec 2026 10:48:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E1F040FEE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797590886;
	b=jUBe067YdXS8Dsm6rlN5XMgnbr7ZkQxmfNRiokOpTw0pTB6IjeAlmQ5WCHfKbagn33IW
	 auzPU4e6hT4FsgdKV9W+S3fumwwMt6XMepKJi88bPqm1bdtVwLJ0WmE292HHr9M5+ZsQK
	 ujLGweOAFrO3LHX71bLdlrfnEK+5L+PplubR6Qo2PUZ8eB6lt8Cv9GqbsoSUtJMOlsov5
	 DfTLRb9xQKNEAifaWKkjmXdO7oB5oUjSCbA64Ory/3W7BnUj1ZrOr5cjtNwMY/ShAI06+
	 Ao43wLsQ7jRvkBXR6DPuyKPaXlU15iNNy/0ORoYcNji31APvWCVhLTHtRl3G6E032ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797590886;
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
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=F2RNbhF2zyQEw8R50x4o77JLAVhV4ry/p+OA4log6/Q=;
	b=Q+WANNZtLILgtB3QkkF9AnjdVVVvn3Cw2mgw1ClGwYf9zo/PTtO5DCzrXfQ7YAxhFLN9
	 2MMohp8tHtBfPjV57GqElnmOl1n+okmvHAoQnGHHDzhSUZLIxPdnaZnPBUinkfBcjJ/5j
	 Cj9aVNVyFi2hFpekNhHBv5qwX9162QN3rxi+aEgiqj4YnPujT7spKLbpL0jZzvOauNAvJ
	 8PHVReETwlSE5eSzEF/+Q+HBHZ1/OsCtpRd2IZ2+5WWtVUhX8473nuaeqbUyjnWioyHha
	 R1HZDHX9LQqXLTqiz3x3RVxzleqQV6hcgZ72Af+aWyQ8BJ0kAp25kcLUgzfYH7Cy+dw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jPPTb/As";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797590886;
	bh=F2RNbhF2zyQEw8R50x4o77JLAVhV4ry/p+OA4log6/Q=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zAvrhAnBFKMrxH3NKXT2XK2RAVtV94uAq6sQ+Lb0dhMz1R6HyF1QMIkN0J1SwUgUI
	 iqsmfEeqXmiYjoqCNYgbbLy+4qexPdsCSVcmyDIUpIfU9aiDeWJS95Bxr0FfIE+r1e
	 GbzIlWYeGsQKjIwQ5vguOhQL4Dhpb8ouvIl7fT0F+4+KXsL/KAcTvETXmo0axd17vo
	 t++w/xCIudYbu8aRqrLGmkPZBd2INp4tgnq5yxgdAgTdfbqcEUBTe4BDy5joQsiiHf
	 4bro5ciN7DzNeIMaH7ZPyszej3ePS6ga2mJjZrl7jKa+/jK8BWgWg5QbE30TL1U2ut
	 UmJ6bHweveSyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E1F040FEE;
	Fri, 18 Dec 2026 10:48:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 05AA42B1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 10:48:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EAA6440FEE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 10:48:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xaGWm4mSdIrg for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 10:48:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4BE5540D71
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=jPPTb/As
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4BE5540D71
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 10:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797590884; x=1829126884;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=F2RNbhF2zyQEw8R50x4o77JLAVhV4ry/p+OA4log6/Q=;
 b=jPPTb/AsbE05JQhTir5qj5whGt/kjzwoD1Yv3cAKECooCzVL1gsmfhW4
 8ZgKnPnSTkG6Pk7KdJUIKet8WV1UCOyA+wGpSK9kRy/0EfTnweyPsZyhW
 qaz3MA582pk3BpOc/LVMrTEvD/Ay/p4r4FT2o5vmBbTqpaFspV8UirAAV
 I5gN5XdtGZ2+kiGSe42HEB15xZTkkvAPOIWxt/CXA6QltEJIOdLeEJ++J
 mtffoztaiUiKdZOz2jk4Qn2n583dEIic+2sBlu1DDNASy8a0Frcg7v4sm
 N78o5XxGhiKRvR9J0mzUVKZb1UlJfyoFnA0kir1l70qIHeLsbL3uAq6D+ A==;
X-CSE-ConnectionGUID: N+FNPthtSm2tryiORgyM7w==
X-CSE-MsgGUID: 8x4uA5lFSPCMuW/uDNfuGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6665051"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6665051"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:47:45 -0800
X-CSE-ConnectionGUID: o6VTDFIqTkGiWrCBqNDWIA==
X-CSE-MsgGUID: sr85DqnYSkWEBtkjqEfDug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18138828"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:47:45 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:47:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 02:47:44 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.11) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:47:44 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by MW4PR11MB7054.namprd11.prod.outlook.com
 (2603:10b6:303:219::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:47:39 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:47:39 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: "Schmidt, Michal" <mschmidt@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "Sarkar,
 Tirthendu" <tirthendu.sarkar@intel.com>
Subject: RE: [PATCH net] i40e: free the armed xdp_buff when cleaning the Rx
 ring
Thread-Topic: [PATCH net] i40e: free the armed xdp_buff when cleaning the Rx
 ring
Thread-Index: AQHdjoTAui5XzT7s0Uq1jfley70QULdinAoQ
Date: Fri, 18 Dec 2026 10:47:39 +0000
Message-ID: <CH3PR11MB566895CFFCB24DFAF871172BEAE55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261218001350.424270-1-mschmidt@redhat.com>
In-Reply-To: <20261218001350.424270-1-mschmidt@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|MW4PR11MB7054:EE_
x-ms-office365-filtering-correlation-id: 58f7c787-0959-45fc-6658-08df5cf45623
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|260925021311599003|260925022911599003|260925021911599003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: j+krysEP9ZI+T7WNQNeDGCznj2IIpCRP5CfujMq+mfNVQDt6DNzF0t2eUHilP+e4I7LjM5ZJKQ77xv3tmY0NbacoPMkfkQ2A6qgVd0DGFF1Xr2AZYYPdYLNUwjUaHq/RTg/zhkP3vD2a0yqlLE7SxGhErAHsJiTk4R48z3d4a+sDkb8rWQ0m3VKvPu8a3+qXstYbM0Tg6ykcKvqaFzbKIooCl8V/1wzI4d1gT5qHPwuM85m3swnSq6mO69qW8ZtAFcIP8BCynhktAl3RHlB4KTb25ciObzcTPXVnYpescbxopPPalvp+sQyyKnMNUu8R7f9gc0yc+sNzpZ+rI+FRITZLKPKc6dDdqqLZIwSL4HJpPPbtb6OyAF/xOMUVAn/JQc+hygNbAWHWJ6Uy3QdoiTcTXsreyQxoFPikTeV4PZD+ksXKp36plofVhwwTOEJODj9SI/fNlGjpihlTH2cWQfddtY7QfPtAmq9PFhdIrhF727LyvwuhBr1V4JR+oQSXXy9LUcPwEheHtdJwNTm2Hs5J3/vHjY97iMm2HwF0becLc14aJPxk/gD/ky9kvbPI6/23QLudEcOb+hvxtN7fxtwqt7DIG6EGvxcwn0d2XGa/ClX/yD1ZVMnnPBgSF8JtBjRNx0D4iiVhIno3adf8t5nzzYypBThNSJnGRlaQw2BlWSbWiQnSvdf83tEJkEX9
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bzN0Vkt0eXJsZWdtUUNTQ0RMTC92aHh6WEQ1ZCtJY3ByUjVoalNGY2xTS2xQ?=
 =?utf-8?B?cmhuVzVXRGR4SnBKT1BGYjgwcVJrSUI1ODl1ZVZrcmhPdVd0V0hxSWd5YXdp?=
 =?utf-8?B?SFlRNTRxdWVmTnA3cS8wUkRJeElsd0RpNWgvMXlVRXV4WVhQL3ByQjkya3Fs?=
 =?utf-8?B?cURYS2I2c1VzTVkwNitIamxQOHFHQ0F0UW8rbHhKc2s2Q0hCc0l2YlhzK29O?=
 =?utf-8?B?dUxVRE1LOVJhcitBdldJTk5zblFkc1NmdzJQdFNBcWVhR01WYzYveFRCcTJ1?=
 =?utf-8?B?MGFGQXJ5MDk4MCtQVVNHKzhzMWtoS1hGRjRDQzFFYlFsMlpHN0xCanlJWTJi?=
 =?utf-8?B?Z2hrODVNTTlBT1YvZEdYQ0J2bUpsN1FJcGhyRURCTjlNQXM1SW4xZVFIMjdp?=
 =?utf-8?B?Q2dGeWtFUGp4SHdXSkRHYnFhOUt5eDgveEp3NFpZMmFSRzZGT1FJeDJkMGJy?=
 =?utf-8?B?NGVQTEVzMnlEUTBaZ3kzcENPL2VuOHN6aGxaN3dVVUZUSG0ySXMzSmU0NUVn?=
 =?utf-8?B?TGprTi9FZWk3aXZCRjJhQ3JRcnBqb1ZmM0dOVm5icXFobVJzWUNESU5XNitw?=
 =?utf-8?B?SWN4cUh5ZGxEQS9qQUJSU0VRVVdNT0orRXpjV1loWEFmSGd2SDRYU0xsdmdm?=
 =?utf-8?B?L0oxbEZPMWVtdWtIQnBjWS9vK2xoNXE2MWJpMHdRMnRGcGVLY0NyR0E1MmhZ?=
 =?utf-8?B?eVJ4TkxiTGI1bytPdUZBSHU1L1U4QUhnVFdJRHJuMGNXMFo0ZHF0cHhTNzIw?=
 =?utf-8?B?OEdrdHhEUUo1YnpvREVlNGpsNkl2ODBFZ0NjeFdURkF6VUh1aEl2OWVmbWdn?=
 =?utf-8?B?TVpORDBWbG1MMUJTdERQNkI5bG9YeWdKVTRHcThNWjUya3BtNlZySEpqYWcw?=
 =?utf-8?B?SW1BN2JFNTZXdFB3K3BjVytBK3cvQW90NnFOUGh0T0I4d1dUM2pFS1dGMWhM?=
 =?utf-8?B?UUVBenVMZk9Cc1RXeVN3dmdwZ3pML0kyTlA3aUMyV0VCQy95aXZEWFhBTkty?=
 =?utf-8?B?Wi9pKzcyeVhBaXFZbkVVdTl3R0d6ZmpuSFRUMDduOTBlNEdwOFFkUDZsRTJ1?=
 =?utf-8?B?THQvU2FCczd5VW1Xb0EwajZtMzlXR2NWdkltVlJTdUNsTW9WWjhZZXBWZGdL?=
 =?utf-8?B?aEZZd2IvMWE5R1ZMYUZEUW9xZWtrbnV4NzU4S3pzR2ZDN0h2R3piZDI2ZFho?=
 =?utf-8?B?Ky8zQWdDaEh2SFBSNjNUZDMwVTkrVjJ2Z05LbU9QL2RsNDB6TDAvZmFFWGYr?=
 =?utf-8?B?cCtKclBBRmRrNDJMbVdKZkpua0U3dDhjOWVXRzNnQTZOdXBSVHdpRzA5WGwy?=
 =?utf-8?B?SC9lckFHQ1RUTlB5a094dUFxNXA1SGdkK2s0ZDEvZFhSMFdRSXFURkxBY2lu?=
 =?utf-8?B?QmcwOFZNRHI2Vy9OSnRSS2wwU0NkR3d6RnUrQnZ5ZTRWOFRxUlM1Vk96NThk?=
 =?utf-8?B?V0VKdHF1NkpkcmJKaEFWSVpscEpxTFRCQk5Fd29wNmpkUWRJSE5QRVZDZ2Nq?=
 =?utf-8?B?Q3hLWUZiVnp3dmZIZldYUUNuVTVHeEFHL0J4K0pCY21ncWhYTnhZQlhORDhm?=
 =?utf-8?B?V0NmTDdTL0lmZ1doRzVONjRBSkFqZXJMSVgrM25FK242NXZkZWxCRjlKWHpL?=
 =?utf-8?B?U2lwa1ZsNU8ydTQ0aUhxdDdEdU5pQmh3YjV5U2Nhc05YeUYxcWlWZG1OaDZJ?=
 =?utf-8?B?ZC82YnprNkdHZTMvS0hrajhWZnBBdGk5UEpPK0h1aDRsOEl2R2ZUcVNPQXRi?=
 =?utf-8?B?ckliSkpDT3pQMEFPYTRCOEhiV1dNY05lN3VkSndqTGJLZWE0OFhLUytNV1dk?=
 =?utf-8?B?dmNqeGltQzAza2NDeXAvMmNWZmFaS00wdDNtTXd6ZlArQ3JmVWlSMGlSbEVH?=
 =?utf-8?B?NGp4WTJkVW4zN3V4RFhmQ25HcThISVBJVmYzY3dGTGRnUGpMU0QyYmZ2Qms0?=
 =?utf-8?B?QzhtU0VCMFh6WVRKWUNjbWhxYXUvbktSMUtNeUMzYmFCUk0zVkFUT2lNRUJh?=
 =?utf-8?B?bUZQQnVSS0t1OW9wTkJxUGE2a3RIWDY0MVVaSHNadlliVzVrMTdpQlloaWxa?=
 =?utf-8?B?Rzl2ZVhvU0ZwSHB2RmUvMlBzWUQ4MG40Ym1NU2pDemJjTkdteEJEK1plek93?=
 =?utf-8?B?dCtSUURoUTZHeHQyTHRUQ0NWU0V6SmNmZXhqWWF1SitBMU45UXZOTVg4aUhB?=
 =?utf-8?B?dldDWCtUdVRIUklUbEdYV1MrczZwdlRvdzlaa2RYWnlwb3ptYmY5VElhYTZi?=
 =?utf-8?B?UUROQWs1aXI0aEpuVFYrTVMrbHJPZm8rMVBDTkZUUHdNL1VRb3h4Q1VjcG5u?=
 =?utf-8?B?Y2c5RFJ4ck5jL0k4RVJXbTZxTndubEN6TjdLTzdvUzQ5VjdiaWRIUzdoVDdp?=
 =?utf-8?Q?ctpF+YSk0aZloqyA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: C2eYI4VicGwoDdm1Agmo3JRT/HcLeDsA2AbxMUhxxUWlT/2ttbVdw8gV/ANP1UYOwTZi9ClWJVhL6abyx56oikIK3nK1XQSAj9fIDgtXdKaUKkWvLaeGEIR9+Ncz9ZSJCPKlDVb8zar3s2zJinfxzald/FEItqvjTMXx5W0ffF1HSeu4D5e7XR+7afZGB2KgYLTdpnN5dyJ2aX80qEejK6gteVVinmgKvjn22ccfFaAIlv4bfQLESbSKi1kjTxo4No+cQMHzORqe7qc3o/gJWBuy9qGDd1DHfENZR64mmBBtfA5V/tbNBGiF6pxt9+fhBx7vTDCaeI9Yk2vETb7lFA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58f7c787-0959-45fc-6658-08df5cf45623
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:47:39.6653 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b1h9UQmexkMcvna2pbc01acvyhyD7k2QfTHr98gGYIq60/ttqIXh9qHS+Yh9AEX35JANotB+iolWw0UXvh79QcAj2HRdOsXVJHXo51iki38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7054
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTWljaGFsIFNjaG1pZHQg
PG1zY2htaWR0QHJlZGhhdC5jb20+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgMTgsIDIwMjYg
MToxNCBBTQ0KPiBUbzogaW50ZWwtd2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmc7IG5ldGRldkB2
Z2VyLmtlcm5lbC5vcmcNCj4gQ2M6IE5ndXllbiwgQW50aG9ueSBMIDxhbnRob255Lmwubmd1eWVu
QGludGVsLmNvbT47IEtpdHN6ZWwsIFByemVteXNsYXcNCj4gPHByemVteXNsYXcua2l0c3plbEBp
bnRlbC5jb20+OyBLZWxsZXIsIEphY29iIEUNCj4gPGphY29iLmUua2VsbGVyQGludGVsLmNvbT47
IExvYmFraW4sIEFsZWtzYW5kZXINCj4gPGFsZWtzYW5kZXIubG9iYWtpbkBpbnRlbC5jb20+OyBG
aWphbGtvd3NraSwgTWFjaWVqDQo+IDxtYWNpZWouZmlqYWxrb3dza2lAaW50ZWwuY29tPjsgYW5k
cmV3K25ldGRldkBsdW5uLmNoOw0KPiBkYXZlbUBkYXZlbWxvZnQubmV0OyBlZHVtYXpldEBrZXJu
ZWwub3JnOyBrdWJhQGtlcm5lbC5vcmc7DQo+IHBhYmVuaUByZWRoYXQuY29tOyBTYXJrYXIsIFRp
cnRoZW5kdSA8dGlydGhlbmR1LnNhcmthckBpbnRlbC5jb20+DQo+IFN1YmplY3Q6IFtQQVRDSCBu
ZXRdIGk0MGU6IGZyZWUgdGhlIGFybWVkIHhkcF9idWZmIHdoZW4gY2xlYW5pbmcgdGhlIFJ4DQo+
IHJpbmcNCj4gDQo+IGk0MGVfY2xlYW5fcnhfaXJxKCkgbGVnaXRpbWF0ZWx5IGV4aXRzIG1pZC1w
YWNrZXQgd2l0aCB0aGUgcmluZydzDQo+IHhkcF9idWZmIGFybWVkICgiaWYgKCFzaXplKSBicmVh
ayIpOiB0aGUgcmVtYWluaW5nIGRlc2NyaXB0b3JzIG9mIGENCj4gY2hhaW5lZCBmcmFtZSBhcmUg
cHJvY2Vzc2VkIGluIHRoZSBuZXh0IHBvbGwsIHNvIGFuIGFybWVkIHJ4X3JpbmctDQo+ID54ZHBf
Y3R4LnhkcCBhY3Jvc3MgcG9sbHMgaXMgYnkgZGVzaWduLg0KPiANCj4gSWYgdGhlIHJpbmcgaXMg
dG9ybiBkb3duIHdoaWxlIGEgcGFja2V0IGlzIHBlbmRpbmcgKGlmZG93bi9pZnVwLCBldGh0b29s
DQo+IC1HLCBNVFUgY2hhbmdlLCBQRiByZXNldCksIGk0MGVfY2xlYW5fcnhfcmluZygpIGZyZWVz
IGV2ZXJ5IFJ4IGJ1ZmZlcg0KPiBwYWdlIC0gaW5jbHVkaW5nIHRoZSBmaXJzdCBidWZmZXIgb2Yg
dGhlIHBlbmRpbmcgcGFja2V0IC0gYnV0IGxlYXZlcyB0aGUNCj4gYXJtZWQgeGRwX2J1ZmYgcG9p
bnRpbmcgaW50byB0aGUgZnJlZWQgcGFnZS4gIFRoZSByZWNvbmZpZ3VyYXRpb24gZG9lcw0KPiBu
b3QgY2xlYXIgdGhlIHBvaW50ZXJzIGVpdGhlcjogeGRwX2luaXRfYnVmZigpIG9ubHkgcmVzZXRz
DQo+IGZyYW1lX3N6L3J4cS9mbGFncy4gIFRoZSBmaXJzdCBmcmFtZSByZWNlaXZlZCBvbiB0aGUg
cmVidWlsdCByaW5nIGlzDQo+IHRoZXJlZm9yZSBtaXNwcm9jZXNzZWQgYXMgYSBjb250aW51YXRp
b24gb2YgdGhlIHBoYW50b20gcGFja2V0Og0KPiBpNDBlX2FkZF94ZHBfZnJhZygpIHdyaXRlcyBz
a2Jfc2hhcmVkX2luZm8gc3RhdGUgaW50byB0aGUgZnJlZWQgcGFnZSBhbmQNCj4gaTQwZV9idWls
ZF9za2IoKSBjb25zdHJ1Y3RzIGFuIHNrYiBvdmVyIGl0LCBwcm9kdWNpbmcgYSB1c2UtYWZ0ZXIt
ZnJlZToNCj4gDQo+ICAgICBCVUc6IEtBU0FOOiB1c2UtYWZ0ZXItZnJlZSBpbiBpNDBlX2NsZWFu
X3J4X2lycSBbaTQwZV0NCj4gICAgIFdyaXRlIG9mIHNpemUgMSBhdCBhZGRyIGZmZmY4ODgyOTcz
ODE2YzIgYnkgdGFzayBzd2FwcGVyLzIvMA0KPiAgICAgLi4uDQo+ICAgICBrZXJuZWwgQlVHIGF0
IGluY2x1ZGUvbGludXgvbW0uaDoxMTg5ISAgLyogcGFnZV9mcmFnX2ZyZWUoKSwNCj4gICAgICAg
IFZNX0JVR19PTl9QQUdFKHBhZ2VfcmVmX2NvdW50KHBhZ2UpID09IDApLCBmcm9tDQo+IHNrYl9y
ZWxlYXNlX2RhdGEoKQ0KPiAgICAgICAgb2YgYW4gc2tiIGJ1aWx0IG92ZXIgdGhlIHNhbWUgZnJl
ZWQgcGFnZSAqLw0KPiANCj4gb2JzZXJ2ZWQgd2l0aCBLQVNBTiB0d2ljZSBpbiB0d28gcnVucyBv
ZiBhbiBldGh0b29sIGZlYXR1cmUtdG9nZ2xlIHRlc3QNCj4gdW5kZXIgdHJhZmZpYywgYW5kIHJl
cHJvZHVjZWQgb24gY3VycmVudCBuZXQvbWFpbiAodjcuNC1yYzYpIHdpdGggYW4NCj4gaW5zdHJ1
bWVudGVkIGRyaXZlcjogdGhlIGFybWVkIHhkcF9idWZmIHN1cnZpdmluZw0KPiBpNDBlX2NsZWFu
X3J4X3JpbmcoKSBhbmQgdGhlIG1pc3Byb2Nlc3NlZCBmaXJzdCBmcmFtZSBhZnRlcndhcmRzIGFy
ZQ0KPiBkaXJlY3RseSBvYnNlcnZhYmxlIHdpdGhpbiBhIGZldyByaW5nIHRlYXJkb3duIGN5Y2xl
cyB1bmRlciBhIGZsb29kIG9mDQo+IGNoYWluZWQgZnJhbWVzLiAgQSBzZWxmLWNvbnRhaW5lZCBy
ZXByb2R1Y2VyIGFuZCB0aGUgaW5zdHJ1bWVudGF0aW9uIGFyZQ0KPiBhdmFpbGFibGUgYXQgaHR0
cHM6Ly9naXRsYWIuY29tL21zY2htaWR0Mi9yZXByby8tL3RyZWUvbWFzdGVyL1JIRUwtDQo+IDE1
NjAwNi4NCj4gDQo+IFRoZSBzaWJsaW5nIGljZSBkcml2ZXIgaGFuZGxlcyB0aGlzIHN0YXRlIGlu
IGljZV9jbGVhbl9yeF9yaW5nKCkgYnkNCj4gcmV0dXJuaW5nIHRoZSBhcm1lZCBidWZmZXIgYmVm
b3JlIGRyYWluaW5nIHRoZSByaW5nIHNsb3RzLiAgRG8gdGhlIHNhbWUNCj4gaW4gaTQwZTogeGRw
X3JldHVybl9idWZmKCkgY29uc3VtZXMgdGhlIHBhZ2UgcmVmZXJlbmNlcyB0aGUgcGVuZGluZw0K
PiBwYWNrZXQgaG9sZHMgKHRoZSBoZWFkIGFuZCB0aGUgcmVnaXN0ZXJlZCBmcmFncyksIHNvIHRo
ZSBzdWJzZXF1ZW50DQo+IF9fcGFnZV9mcmFnX2NhY2hlX2RyYWluKCkgb2YgdGhlIHNhbWUgc2xv
dHMgcmV0dXJucyB0aGVtIHRvIHRoZQ0KPiBhbGxvY2F0b3IgZXhhY3RseSBvbmNlLg0KPiANCj4g
Rml4ZXM6IGUyMTNjZWQxOWJlZiAoImk0MGU6IGFkZCBzdXBwb3J0IGZvciBYRFAgbXVsdGktYnVm
ZmVyIFJ4IikNCj4gU2lnbmVkLW9mZi1ieTogTWljaGFsIFNjaG1pZHQgPG1zY2htaWR0QHJlZGhh
dC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaTQwZS9pNDBlX3R4
cnguYyB8IDEzICsrKysrKysrKysrKysNCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25z
KCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaTQwZS9p
NDBlX3R4cnguYw0KPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2k0MGUvaTQwZV90eHJ4
LmMNCj4gaW5kZXggN2Y2OGFkYjUxMDliLi4wZmE3YjBjZTY2YTYgMTAwNjQ0DQo+IC0tLSBhL2Ry
aXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2k0MGUvaTQwZV90eHJ4LmMNCj4gKysrIGIvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvaW50ZWwvaTQwZS9pNDBlX3R4cnguYw0KPiBAQCAtMTQ3MCw2ICsxNDcw
LDE5IEBAIHZvaWQgaTQwZV9jbGVhbl9yeF9yaW5nKHN0cnVjdCBpNDBlX3JpbmcNCj4gKnJ4X3Jp
bmcpDQo+ICAJaWYgKCFyeF9yaW5nLT5yeF9iaSkNCj4gIAkJcmV0dXJuOw0KPiANCj4gKwkvKiBS
ZXR1cm4gdGhlIGJ1ZmZlciBvZiBhIG11bHRpLWJ1ZmZlciBwYWNrZXQgd2hvc2UgcmVtYWluaW5n
DQo+ICsJICogZGVzY3JpcHRvcnMgd2VyZSBuZXZlciBwcm9jZXNzZWQuICBpNDBlX2NsZWFuX3J4
X2lycSgpIGNhbg0KPiBleGl0DQo+ICsJICogbWlkLXBhY2tldCAoImlmICghc2l6ZSkgYnJlYWsi
KSBhbmQga2VlcHMgdGhlIHN0YXRlIGFjcm9zcw0KPiBwb2xscw0KPiArCSAqIGJ5IGRlc2lnbjsg
YWZ0ZXIgdGhpcyBmdW5jdGlvbiBmcmVlcyB0aGUgcmluZyBidWZmZXJzIHRoZQ0KPiBhcm1lZA0K
PiArCSAqIHhkcF9idWZmIHdvdWxkIHBvaW50IGludG8gZnJlZWQgbWVtb3J5LCBzbyBkcm9wIGl0
IGZpcnN0Lg0KPiArCSAqIHhkcF9yZXR1cm5fYnVmZigpIGNvbnN1bWVzIHRoZSBwZW5kaW5nIGhh
bmRvZmYgcmVmZXJlbmNlcyBzbw0KPiB0aGUNCj4gKwkgKiBzbG90IGRyYWluIGJlbG93IHJldHVy
bnMgdGhlIHBhZ2VzIGV4YWN0bHkgb25jZS4NCj4gKwkgKi8NClRoZSBjb21tZW50IGlzIHdvcmR5
LCBvdGhlcndpc2UgZmluZS4NCk1pY2hhbCwgdGhlIG9ubHkgdHJ1dGggSSBsZWFybnQgZnJvbSBt
eSBjYXJlZXIgYWxsIGNvbW1lbnRzIGxpZSAod2l0aCB0aW1lKQ0KQ2FuIHlvdSBjb25zaWRlciBy
ZW1vdmluZyBpdCwgdG8gZWFzZSBmdXR1cmUgTExNIGdlbmVyYXRpb25zPyDwn5iKDQpJbiBhbnkg
d2F5IHlvdSBoYXZlIG15DQoNClJldmlld2VkLWJ5OiBBbGVrc2FuZHIgTG9rdGlvbm92IDxhbGVr
c2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCg0KV2l0aCB0aGUgYmVzdCByZWdhcmRzDQoNCj4g
KwlpZiAocnhfcmluZy0+eGRwX2N0eC54ZHAuZGF0YSkgew0KPiArCQl4ZHBfcmV0dXJuX2J1ZmYo
JnJ4X3JpbmctPnhkcF9jdHgueGRwKTsNCj4gKwkJcnhfcmluZy0+eGRwX2N0eC54ZHAuZGF0YSA9
IE5VTEw7DQo+ICsJfQ0KPiArDQo+ICAJaWYgKHhkcF9yeHFfaW5mb19pc19yZWcoJnJ4X3Jpbmct
PnhkcF9yeHEpKQ0KPiAgCQl4ZHBfcnhxX2luZm9fdW5yZWcoJnJ4X3JpbmctPnhkcF9yeHEpOw0K
PiANCj4gLS0NCj4gMi41Ni4xDQoNCg0K
