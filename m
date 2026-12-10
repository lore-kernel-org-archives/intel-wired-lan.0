Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF68B606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 10:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9NHRqBqk;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P1CILbcm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C164A81239;
	Thu, 10 Dec 2026 10:33:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bG3y59wX7d0p; Thu, 10 Dec 2026 10:33:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 26FD681253
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796898788;
	b=ZD3PGAwva49o58v31P5Q2zgYWCnQWk3xx/6J7HxyF1KC+yhgHlxpb2sHcRkKlltUy6SP
	 5mxuhZEdtp+AnfJX1kiI/i77oRMjVn6emG39+W9NGNUggLpnGFVaL+4e+pkTLdD+5j0Py
	 ojQ/aMTrHNcquT/ZybVBqqm3Y2+AjKx7x8nq0s/GvDNo9kgDKzTDeupSQ7Yxy2isN4RAv
	 NhH4ViOCCjXI7ySzfLC2wNzazpr8AS77g5JxEQO/Cq/nRXMb1wZ+FmrWNzDQ8WVxq7KEB
	 0wkKZqus2Eu2Ehma68Uel1LJZZvGYNdmJW7cyL8cukJuDtun5wwPKiweBLgGvJLCcpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796898788;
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
	bh=oGuB5THAPnPBTX8SEbInIUdyxVnG7MgVyopz4KMWkLo=;
	b=V7xWFdScCREL1XT+kn1r5XBw/dV83dIzdhu+qA/VMBRRILJQGuij4GDZGAo7JXmwcQh7
	 h3HuguPn0bPmtWPxJuxQYaw9MEJKebl4Hfd9EgM3CwLjcyWuHlg25+k92j5Dpofvw0BNC
	 D4irYkbI/E82MYhqS4tYVvIYnRiVjP2jEYOWTW+P7WJusoJjC5lNmvDQUpIUf91rc53TV
	 z+OKAqRyFUmbGeYVVqcK1ouZ1NTCpd5ubF2mEbGkC9iD7v7pFvplr/Ddp/eXFbyG3xoxW
	 /pDYZhAddX1IWSRuGFl57zPVzQ/hQZS4wQ3nTFQSenQ5uXTDf32ZNlH5A1IVnht4ghQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P1CILbcm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796898788;
	bh=oGuB5THAPnPBTX8SEbInIUdyxVnG7MgVyopz4KMWkLo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9NHRqBqkq691Mz93XFMAoxqcn7hiwNfU4Q493DnASHthqzd3Ucs5tK+DmMa2LmQs2
	 94X2ByNA9f03VK4XEalz0mP1am2uCt7HykIUou9js300gQjX5J1AJCGovpsUMmJbzS
	 Q30neWuKqfRg+QFS2W/ZplwruEqMlDpjI4/w9WFodAApyLasw004v3Px/ytU8dBgZj
	 eA3oep8evF0IgBDUW1EvwgLBzk7aaQvQOeU2VbMJoleF7LdQNY9BcvrvfPLGBgsG3W
	 xT9h3r2ghvewB+preivPDdoJrzEwUNY4cChQe5d9noVG9uSa3LT8abnrKXweJ8UOH3
	 EEy+/JRacdvUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 26FD681253;
	Thu, 10 Dec 2026 10:33:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 78D2B47A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:33:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6ECEB81239
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:32:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gdePLQbeBODY for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 10:32:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDC528122C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=karen.ostrowska@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=P1CILbcm
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BDC528122C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898776; x=1828434776;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=oGuB5THAPnPBTX8SEbInIUdyxVnG7MgVyopz4KMWkLo=;
 b=P1CILbcmrsnvz7ecmwHk1iw1NWJq8LYEIs6pv3kvM+tdEBOM52tLtMfW
 jaeVEB5e4cnZDS1XRM4Efa3FB1wy7oFjLpnuC0VZVj2/zmenWiSd7466E
 tBhgdVoQvNOVxJkql2esvYI6JmeDIwMDwH3eYFYB/YrEZGtmhuK/BrwwY
 j7A/P3GoJsnGe078Xv/qPP+cbmD/t8w+2jQRIC/QQbPqR810D31FB1Ocm
 LWZqREAA1HP8kKKIBAc9KfzIDOEo2x0pQRHJEWi4olcKWgC3NRI0ht9Q/
 nmDb0VKlZMbAgJVeqYzFswByMEUXmeixc/Enaenigw3VLcCW9PCcAouAh A==;
X-CSE-ConnectionGUID: Brmkh3tNS0eTau6zka5Wtg==
X-CSE-MsgGUID: rNwj9YOOTVOzQJJVgPDdNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5810085"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5810085"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:32:55 -0800
X-CSE-ConnectionGUID: 7mcJRcx8R/+tXJWqBI709w==
X-CSE-MsgGUID: UWBN/PxxTT2anzSiaMoIyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16089177"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:32:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:32:54 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 02:32:54 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.7) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:32:54 -0800
Received: from DM3PR11MB8670.namprd11.prod.outlook.com (2603:10b6:0:3d::6) by
 IA1PR11MB7823.namprd11.prod.outlook.com (2603:10b6:208:3f3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:32:51 +0000
Received: from DM3PR11MB8670.namprd11.prod.outlook.com
 ([fe80::84bf:536a:4667:8469]) by DM3PR11MB8670.namprd11.prod.outlook.com
 ([fe80::84bf:536a:4667:8469%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:32:51 +0000
From: "Ostrowska, Karen" <karen.ostrowska@intel.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
Subject: RE: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
Thread-Topic: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
Thread-Index: AQHdiI9kYCiALVmCgU2Fxo+UvMJY8LdWDpgAgAAB11A=
Date: Thu, 10 Dec 2026 10:32:51 +0000
Message-ID: <DM3PR11MB8670F5F54B1AAE868ECE3BF5E9542@DM3PR11MB8670.namprd11.prod.outlook.com>
References: <20261210101501.1314320-1-karen.ostrowska@intel.com>
 <179689793472.3307.5147653355057662922@kernel.org>
In-Reply-To: <179689793472.3307.5147653355057662922@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PR11MB8670:EE_|IA1PR11MB7823:EE_
x-ms-office365-filtering-correlation-id: bbfd9295-7f18-464f-5713-08df56a8f176
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|3023799007|38070700021|22082099003|261028144727099003|10067099003|18002099003|56012099006|261022105027099003|261026140227099003|261102123227099003|261021121427099003;
x-microsoft-antispam-message-info: 2LMLf9zHXXtdXv1HTyxhf1ug5g63GyIyW/d7wblbmrvKHbv8lc6mrWLyhEb7eQb3MUv1RpJYaasTc1jMWCTlo9Jll9/BbWFMWVSzgSLDCw3BEb1SC7J8SssLl3tcueuJKxlu59MuxqVF5IjREBKwulAYnnk6NFKLr3uSSXdtVxkP/0bnt86vP1Ef3kN/HiXM37WfriN9dhyjXztSyBuBtQLkiHgGMsF80aWKdEISfYyXnXehiYUHnce3HtqQA0ID2T3J3SYxKiyyogPReUBwBlPjS58QUHYFb6N0McnwLLrHrlCbVwNcWWOEhFx0VILADQSzNzL+9zx+g1Y2TDma3IV6RbzkMYMYx9Q1A4qpSZ0kwh81yk0w/IHjFJXJuLxuqwFP6X3ijouqzavyb81OSyjWCYQzArd+KYs4Nbp8lnIcAsmRSheEuMYAxLWfSVdAEuis87ZsX3aX4dOVBcavyrJ4cecS8L3sHJN6hOsiYH7ePPTNnacvgzm+6YL0d7L/yAumoAdcUSLBWnHQHx4pxAVqBMv8lHpi46Gh2FPdZJPlqrgVQu5km81pd/VqVXwRIySkGixh0gtDZnkxkH8R16kDVsA89vTMA6JDe8cUdL6VzD5e3vma35ewkVjIKsoYMxbuqafnmvYNWmIq6e9gTJhJCIuOhQr1TklWSksP06o3QXWqLiJzfc8/pP+kun9fbUnaxWGvkJaeBGNXsN8Vsbfc6+AClatekxxiz33hHoY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PR11MB8670.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(3023799007)(38070700021)(22082099003)(261028144727099003)(10067099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OEhZaUUwNFlIRlFWUHlTZlFVUmlhVHRObGNIZGY4dmthQXB5TVBMZmlRVndm?=
 =?utf-8?B?U0hZeTcwcnJ5b1BYdis2RVFuMWxaNG9ZMTQrVDVQY09mSDFBZDRqdWpTN0p3?=
 =?utf-8?B?MXhQSHNlQXc1b1Q0RGxaYUlCbUk0azdSbXNOTVROanQxRXlwTkllVi91Q0tB?=
 =?utf-8?B?U2w3OWRxWHdySkFTM21heVNaME1wTzdIVTdvT0Mvam5OUUFzN1QyeEF1UzZ1?=
 =?utf-8?B?dVp0UVFQUFJiNlRDK3ZhTmlxOUdaU3Jtc3ZEU3NTYVUvUFNXbkNuOUViK2lM?=
 =?utf-8?B?K1RlSGRQYjA2cW41T254Tk1JVWhJSjNsb0lxRjdLd1pnUWVkcDhaUzlqSGhl?=
 =?utf-8?B?QjhwMTMwT1A0Q3BKR2dFZ0tkMHpSWGk5Z1VsRVZWeGN5b08vODNoeExjYkNU?=
 =?utf-8?B?cnBJemJoNzQ2K0JmVWxSZURScWJzT0pRUTNwWVdqcVBHcGlBT3RyQXNSMGJx?=
 =?utf-8?B?LzlrdWx5VmtlbURSZWJpamVUMFJUL21IeXRMSVpORXVMVlRDSTBCU1dSQ2sy?=
 =?utf-8?B?UnJiMUp4NkNQRHF5ajZjSGF0YVM1aTB3cjBOWmRQNGhESklvN3pVMnRhZ05U?=
 =?utf-8?B?S2R4MGhUMDF0VnVDaGh0czhDem1Dajl3QWd5MVFqdXpnSzMxQzB6cVdna1Ja?=
 =?utf-8?B?WjBWaE1Vd09jK3YxODRIKzNuMlJkZS9qbXlsRDlVQktQbXNvYzdVMm9ocW1H?=
 =?utf-8?B?Ryt6cGtISUs3dVI4TlBrdHNCR2ErSFF0N2RkV0JXNnB2ZDI5VE4wd0VGcU1s?=
 =?utf-8?B?Z2lSSldaTmM0VWpwZXhMaXpoQzBhRGltNnN5akxLc09NRWEwVTZYTXpQQTZz?=
 =?utf-8?B?VTFDTjFURHY0eWl4SVNHYVFGb29PMi90b0dETE1OZUt5Q2w2TWo3OVlRS2pv?=
 =?utf-8?B?L21VMG91YUowTjBHUDNzclFOTlBnYUYxS1NXZWJjZHJzUm1CSFZ2Z3BWcFZF?=
 =?utf-8?B?aEw2Y3JyZHQ1ZmhxeTZvd2lHS296bDIxdXFBOEliQWd2L2w0Q2g0cjNvclFM?=
 =?utf-8?B?bWdjNlZSSmtlbVVQL0VGanI2ZGVjQVNnVXBSNHJtOGhTZjVQaU91NCtzVVcx?=
 =?utf-8?B?V0VQOFpUWVpyQ3ozcUFGOXZtKzRnNlFzMDFWclk5QTdYRWQ3RGpGNys0bmZN?=
 =?utf-8?B?Nk5ER0dEZXUyeXI4VUVhcTVWbS8rZlBJNEdmRDlTN21pQUtEZm9SeDBxUnB1?=
 =?utf-8?B?K0hRUGlYMTFCdWZ4VDZvTURiRDcxY002TXBObmdqeUR2NnNnWjNjcWQ1Y3pB?=
 =?utf-8?B?M3R5bjJxN0FMT1FSUWN1cGUwQVZ5TzdVY0J3WTF6MDkzdUNVWVVpT0NPRWYy?=
 =?utf-8?B?N3F3cEllNjhHMDhLMmUvM21jcG50dnM2V2ttUUtsOVVSbDB0aDRKNnFlSHcw?=
 =?utf-8?B?dGtkQnNiMDZSdUYvRVZsUTFZTktpL2Y4TStsR2lNdzRBaW4xRkNIa0txVUFa?=
 =?utf-8?B?RFdIcHpYOTlxMmZJYkN3bzRzZG50OGJVZzRoeVIvTUx1b3FSaEREWHpLZ1NF?=
 =?utf-8?B?cno3dVRvSCtTYUpGRVhZV1FVdW04enp5RWFjby9mWDJOR3JicjRwd05UQnU2?=
 =?utf-8?B?TlVpRXVJRHRBekFmSXhYd1daNmlqNnNXcDBMQU1sRGxmVGk2TzZGZFFuMnZt?=
 =?utf-8?B?UXpLWVNUMGV1Mm51UVo4SDhhWFl5R2xsWWlsK0t5L3FCUDVCdmVnQWdlYUti?=
 =?utf-8?B?KzFrK1puN1pjZEtzVlNGY2NGMEMxUlROeFhoU1U2NjYxTVdwczN1K3J2MGp6?=
 =?utf-8?B?REdoU080Y2NjSjh6UFl2NHR4T0ZncWY2bzlCeFR6TE1QUUtWSVV2NVZjYVhW?=
 =?utf-8?B?UWQ3dVZQVUdkNXNXRmVQckRqeE9vdG5remE0SUY2U0dPaDdCNUplNmRnWG50?=
 =?utf-8?B?Ti8rcFhLY2EwbjVYMUUyQ3laemVscFlYcEwrZDFvWjg0cW92UmgvNVA4YWQr?=
 =?utf-8?B?T3dpbCthQzRKTUtsOVBZOTR3cDNlUExWMTNWL0tUQURXWGNtbG1QZStQZS9U?=
 =?utf-8?B?S1d4cnkzL3JuOG1pN1d6MHE5OXgwQkZNOGpLNG51OWE0WmpBV0VJMU5ITEJo?=
 =?utf-8?B?S0lKbm1yL2JIc3NpZEo5ajVQL1dja1pxZ2VMdkkwd2hCeWxEREpaWlF1Y29N?=
 =?utf-8?B?c2l0bDIrTXNrM04xVXhkalB4UEUvMkg2TVhRZm40aXk3MzhiVmhkamdKZ2hF?=
 =?utf-8?B?VXNyMHErWTMyRW5uQ3l3QkRPZ2tKRjJ5UmNzb1BLU01yMFlXYlRHSWk0cm5K?=
 =?utf-8?B?eWMwU3dXSHpTc1EzakVCYVFmcFkzTWh3QlZGZTFhajY1Z09EZHVEQTdXWGZQ?=
 =?utf-8?B?bkZqNGJLREJDczRkVFEvSTdHZldxbURIcXpMZm51K00yazUwRGNNUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Xp8Ph/F3/CZ41Z53Ine4lAtHje8f0N6dwKaHSELIb91Joqi5yMS3gpVj3/8DdULCA6k3TieCZlpqMXb7TjxP8oCQWRzuWjog4TPxaGmzeJOBmPJ/Yd+/FE7L1R/TxKJ7UGZjiV5Q6U0+FZPJbuygilYZS71LDLuQDFvDy2d63HWElLYXrunp3Zflioa7AYLnegyaqHHA8juaVPrnmYd2uIG57VtlDWSn9Tt2BxxSfwirtEAKPUv8kfezYTvxO1OPGYQZX1FSpbv3TG/i2AmCXczF1Ljo3OXOkcYv+uf1UTsSdtS/50VJuITi48fRMRJE6WcRzgDJT1Sl1HtnM6ggUw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PR11MB8670.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbfd9295-7f18-464f-5713-08df56a8f176
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:32:51.5226 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e+uo+uRPLcx6v4t+E44ZrOwJV30LBjE7La7J6zRzh13vCWqyNrRytdB4g8MuyKY+MoBZSwAY2y7KwElTxnJl4gTCVNEBnZPxyFTLzvyKUcc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7823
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNClRlc3RlZCBvbiBhbiBJbnRlbCBFODEwLUMgZm9yIFNGUCBbODA4NjoxNTkzXSwgTlZN
IDUuMDEgKGVldHJhY2sNCjB4ODAwMjFmYWEpLCB3aXRoIGljZSBidWlsdCBmcm9tIG5ldC1xdWV1
ZSBkZXYtcXVldWUuDQoNClRlc3RlZCBzY2VuYXJpb3MsIHdpdGggYW5kIHdpdGhvdXQgdGhlIHBh
dGNoOg0KLSBQRiByZXNldCAoc2luZ2xlIGFuZCByZXBlYXRlZCksIHRoZW4gZHJpdmVyIHVuYmlu
ZC9iaW5kIG9yIHJtbW9kDQotIHRydXN0ZWQgVkYgd2l0aCBhbiBMTERQIE1BQyBmaWx0ZXI6IFBG
IHJlc2V0LCBzaW5nbGUgVkYgcmVzZXQsIHRydXN0DQogIG9mZiwgVkYgcmVtb3ZhbA0KLSBmdy1s
bGRwLWFnZW50IHByaXZhdGUgZmxhZyBvbi9vZmYgKHdpdGggdGhlIHBhdGNoIGFsc28gY29uY3Vy
cmVudGx5DQogIHdpdGggVkYgcmVzZXRzKQ0KLSBkZXZsaW5rIHJlbG9hZCBmb2xsb3dlZCBieSBh
IFBGIHJlc2V0DQoNCldpdGhvdXQgdGhlIHBhdGNoLCAiRmFpbGVkIHRvIHJlbW92ZSBSeCBMTERQ
IHJ1bGUgLi4uIGVycm9yOiAtNSIgc2hvd3MNCnVwIGluIHRoZXNlIHNjZW5hcmlvcyBhbmQgTExE
UCBSeCB0byB0aGUgaG9zdCBzdG9wcyBhZnRlciBhIFBGIHJlc2V0Lg0KV2l0aCB0aGUgcGF0Y2gs
IGFsbCBBUSBMTERQIGZpbHRlciBjb21tYW5kcyBzdWNjZWVkIGFuZCBMTERQIFJ4IHJlc3VtZXMN
CmFmdGVyIHJlc2V0Lg0KDQpUaGFua3MsDQpLYXJlbg0K
