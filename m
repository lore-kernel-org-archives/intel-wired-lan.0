Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1E2606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 13:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=I2pb4IVr;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hydhpb/g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D55A84057D;
	Fri, 11 Dec 2026 13:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 83wFpufnzIzE; Fri, 11 Dec 2026 13:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B4D04052D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796997197;
	b=NJz/c5ehvfgCn8Td9oJzRo347d8XrnRB9choXq5czZxyuPIdU/wmfEe/jBCuj9z120d2
	 4U/20WM16jTEpMsNps+Krg1E9/NqLscypZYuwiDE95WeonnC5klIAX56hPm2cRnYihJ0c
	 ik2TMp1SCrajeNvWef1ifWrFlvC46gLXLWRtFlf8XvWg/VrFGx0XEx1xwN9AkpzpYJJwf
	 YH7EIyyomAdxOhSZZUJyusHhNmXXQ2AASuTqvpFWl/O7MtsSD+s1VIfLAMy20kGzXmGZU
	 U4QwVNnQy2UTchd4qSaPGc3c8yO8yR/BYdOonBMTfw57DwRCv6P9sfNjEjGY/iM1E7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796997197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	bh=uKXLSqrDVoAHZoqxtOKqHCC6SBen7jPDjwfPH3A/6C0=;
	b=WAxqpyNDlLuDUD6GzLOvRcl7bryLjJJTHdNy7Mn2xLLU1kOb43XMa5nTyvo0Ag0v/YhW
	 PrOIeMBGfcAnqXA020ystoSmBjoxhj+LwLzX8Mm0qBdd9In/vxFnHav5fqeeeg6/IngAr
	 wvSwt4pXkbME1/tn0fkcmXu9iPo0AK9FFufYCaPq2EudNqP5ToKImnKisKVqcIGK2tarv
	 2cz3deVbpAW0HTjH5ZBcF5q5OW7ZnTlqV/16QzRI9jFZW+5PsdMaC8mp5MW2eMpgA2ydn
	 nuc2FKyjZ8lPxqS+eOHE95Z4jsL1blw4THfZtOxXHk0lSJy5Og3vfsN1H7PVWpOqRiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796997197;
	bh=uKXLSqrDVoAHZoqxtOKqHCC6SBen7jPDjwfPH3A/6C0=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I2pb4IVrfkchN+gwBjHYDiecfA6IYVpVfa5I/okJsMwFVKg9XI+JcgD+e2Of+cfzS
	 TpTgQxlwIncToCWUoz7R6FM21Msq0omqM+WLUdYxaKf4NabT6VHkWEOoFkQvDytSIR
	 DnlLXSrsHo3jhq/PZVDNSr2JekPKKHUEeL8stXsa8O1xQzv9v0V/ZzjmqiVMxXpNAj
	 9CQ8ZzhokWbV0t3v+Pbp9llNLX7NS6fciS94nMvdNU3HsEWFkovJTrNGgUN95++5xl
	 9zH3tsF1NMWuegWZ5mmw+PRJgiIdapfbEKzRChKRTHrIUPh9bBQENIZILw6soSSuDN
	 F5c58ZjUumDgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B4D04052D;
	Fri, 11 Dec 2026 13:53:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E88E336A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 13:53:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF453406A6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 13:53:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id baoFHOHmlOM6 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 13:53:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4DB86406B1
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=arkadiusz.kubalewski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Hydhpb/g
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DB86406B1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 13:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796997195; x=1828533195;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=uKXLSqrDVoAHZoqxtOKqHCC6SBen7jPDjwfPH3A/6C0=;
 b=Hydhpb/gJAAGAbT8ojjtL/XhNoCFHEGrqVHownAAya4GOREZEiw4zJfn
 7132eq7BbxPzNxHOtPlb13qU4dt2SA6+uPQeEj6zVZbJFMECMH/WJSdYH
 0Hv5lBS17QhttYJSxqDao7N7FXQw9Bte7N0ba1I7mP1sGHkKxuYnONy+E
 g76vekAzq1Dt91qr/M6vWqLvmb8d+gkq1hbVe86oSLHkPtFV126WbmC0f
 nvJWm+rLqgefAJoB9+frWLgc+niTV1uGvWAD9uEjFd+3HRerhQdj1g02O
 ihd0It/U9n9nkN/3D69uc0hxmEDiAg8qmLkG4PFkah5xadgzWo7184y34 w==;
X-CSE-ConnectionGUID: YlC5jnJmRlGmWu1/JgwSYA==
X-CSE-MsgGUID: Qx/L+XQsR0W1o5x2r+CuWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5945017"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5945017"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:53:13 -0800
X-CSE-ConnectionGUID: Pd8VNBwhQL2kjb4U+0LuqQ==
X-CSE-MsgGUID: bSHyOPnZTMiTtjuBujF5TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16442346"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:53:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:53:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 05:53:12 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:53:11 -0800
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by DM4PR11MB6095.namprd11.prod.outlook.com (2603:10b6:8:aa::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:53:02 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0662.017; Fri, 11 Dec 2026
 13:53:00 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH iwl-next v17] ice: add support for unmanaged DPLL on E830
 NIC
Thread-Topic: [PATCH iwl-next v17] ice: add support for unmanaged DPLL on E830
 NIC
Thread-Index: AQHdiAEFp7GXgDUW2kalZrwMPFUZHrdWhFWAgAFVAPA=
Date: Fri, 11 Dec 2026 13:53:00 +0000
Message-ID: <MW4PR11MB6984175A6765433213F63E499B532@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261209170838.657380-1-arkadiusz.kubalewski@intel.com>
 <sashiko-outbox-261724@kernel.org>
In-Reply-To: <sashiko-outbox-261724@kernel.org>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|DM4PR11MB6095:EE_
x-ms-office365-filtering-correlation-id: 95ccf05b-bcd7-4e02-1926-08df578e119e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|38070700021|18002099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261021135927099003|261009221727099003|261009220027099003|261009221227099003|261026140227099003|261009223327099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|5023799004|4143699003|3023799007;
x-microsoft-antispam-message-info: KYcL0MxA97anIG9NXNJ+azujEbYV1YVUmbuCXk5TvBiBbg+sy6Klyg6/VhcPVm7REED4aHrcps/k9A4wCJJW8dBGyf8j0voUzRjyVw0c/p/DvwAU7/jwANrfz09xzqtdEVLVmb1MgwrMZq9HsPROP4sVdEsapi/l0tH2Ucb5/p+IC40+bVqqhTXZpk+httYJIM0C+YXFN1GzDqN9USPWlbrzqJ9i3uawm9ox4diqsqw+aDb7SF8qn/ItTdVDvr/BQkkaxjZUGB2PkhFR9CoUHGkjF8+87A4jnVFdjWHw0cyIUKcbn9dbPeu83CXIiUHD5jLdqtnO6PtUz8qwSZUhnNbyojF9VpeyIz4OITObh8zqa4n/0JyNLaaqyLP/dL9RtVxtN/4IhfGcltX9ABr9QMcM4Bo7dTxx59bGAFWiBIDDW+b3sp5KVfeEyv7UZzbkI9fVn19Z5aUSj+zUDew6qv2DQBPaRvld8cAIYFuOXUsXbwxTxU3HVlLLFX8g48wS6JKp0K/EKo/Fwpo9m0i9doMI4BI0YH6I5YU4czZY3clf3flAuyrxmDi0j9+OHKj9D4aageHBPvwrE9p61/7Hd5UJ413UJZnxgN/Dcm4OqHyKQyv4qwWcsdcGet3xYCoq50uTB3T4e7hD/vqzD9qYhy3g0HGCvf2roN6i3ObpmGM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6984.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(38070700021)(18002099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021135927099003)(261009221727099003)(261009220027099003)(261009221227099003)(261026140227099003)(261009223327099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?pCF749IKzy4BNyl9xaVb8r38ugRsf7aSvkHUcNaxYy9D/res0+flqcBVD/14?=
 =?us-ascii?Q?ikNs3Sfwi0gpkuBkEW4TZfPASNeTuNeA4K3TH3Cqc8D76cW8zu6UO99dbgls?=
 =?us-ascii?Q?LsFc1RojsFuJGU9Vm7PPbqnkVV8LeBYSNl+WSVncaeXuQLzj2HAOCic+iPq2?=
 =?us-ascii?Q?dNum+XpbgIY+5B2JWPjiC2fuWDMXxZ8r0sTWAVtPiOazB8fW4N23ajPBfhfN?=
 =?us-ascii?Q?Ck0XSqw174L5Aq2qlCCLVMQSu1b/bjxaUD3Qfv4wkuLLeerhMdYyJek188+7?=
 =?us-ascii?Q?dhXSKv9pQB8u8E5OzU9hSk9sQapG31O/zwyR4a5XKmvEOOFMXrXMnCImDTaU?=
 =?us-ascii?Q?j8a6ylp8eswD554MHMSBfoPdnBtl0235VhUKZ9t9QZGjIa4tbjWw9F/2vIz9?=
 =?us-ascii?Q?9i/4GsyiJ+awWryJsE/wsm0kBQpeSNFwSy1Pp16hgwhJCsWaLDR2RTNk2uYp?=
 =?us-ascii?Q?UUGyUukxR63Ccr7yFw+w4iHPJaimIBtbKzy2uJC8bjFmgyXbHTFHLVowPFxi?=
 =?us-ascii?Q?KIKrpPoG8+AoA9oZx9G1QpVfsuubbP8Fo4/fbbARXVqFkpWm9YJQ/Pr5CBOo?=
 =?us-ascii?Q?qrFz424CAe7HjK0gFTlAmFrikqjZCOrPsIj2nC/LexfeA4DOX36Z7bIawYEf?=
 =?us-ascii?Q?/aQC0PQXX6rNa2pzIKdnxIcxrq1J2XaqLvbU2oouyAT3x+dFjRGUN2cjjVo0?=
 =?us-ascii?Q?VCftj2viXr2eEg+aOzHpvHgr4N3xvR3VlVu1tWwPWN0ir9rReDXwlrKHWxyF?=
 =?us-ascii?Q?k0FWXD5mIkp9atto0GyGbCFX1Gumzp/q+ZKzloJWbYX8UbccIFGP7bNiDPIS?=
 =?us-ascii?Q?t7RnLTcZUu85siGvjUM9GuatGKCSXnd5S0z42o2jqRpIk8Pw9vF7wpUc3VNA?=
 =?us-ascii?Q?kqRNqLyF/nABzV8OOTLEQ5Oqpb9sXZDWvmBWmCq095yYRDxXAwFugaNKCwBr?=
 =?us-ascii?Q?TsAf0TsrzUiyBnUicwEbA1j6yzdhoAvBWR8+0YtTobErO/hdwbOPvch2swWU?=
 =?us-ascii?Q?qmY0CCwED2t3WV3uWZHj86T7um1YDdJ7jgvwvdmPfhOIXuPB1WmfJ1Dh7H8v?=
 =?us-ascii?Q?bkqBLwUMZMQDiMdcfNAbUT897fN5RbA463Y1/EWGUrxa97Zks9GmAgFyp0Vr?=
 =?us-ascii?Q?IZjcgXAXebVu6rMzjg7yNtX46V8DxCyHT/n+xqw2qiQloJcz8hoEzj70Y+vP?=
 =?us-ascii?Q?AyPc5pIOojw2kup1hkYyDvS7luTpvP6Jy6goDLdia91GKUdazDHv5oT10raY?=
 =?us-ascii?Q?maz06FtgkeJFM2zMU7PID4Uez9MwjnaXDYMSLc3CihZ6AMEQTLRPN0Z9kBb5?=
 =?us-ascii?Q?zbxmrKCG1luA16mA3M6uiIwP8gXO1otY7MiT7djubX4RWyVeQex9f27m/N4J?=
 =?us-ascii?Q?lVKT1W/JWyHrTMzE49sg0+l/sB7aQa19FJ/XYoFxHxNH55jK9V4hbWsplWsP?=
 =?us-ascii?Q?LAwCohp0faw9Xrm7gQgmQ3tRNOmgc1V7z4FCUkkVpBl6jIR2BM2cI9vi4vBm?=
 =?us-ascii?Q?8HxRNfRkLHoO4ea5Fz0tcyTfP9GJh0oXnFqNMoDHqsYIGXD96Jqh3NE+Euiq?=
 =?us-ascii?Q?56wadYtc0S7Crs4kMvAcC2TbY2Wh3Si1OBkKb3dseAOMxK2VF3G0DoYDiqjf?=
 =?us-ascii?Q?af9A9pVA0Q0s8TcHbkwJPPYhnoMFqhbNGbrqh+DhBN8QQO8iEEY5lXDHung/?=
 =?us-ascii?Q?ZaDuiB6udd6BL8ZXwPfinfivuBQE/2uF3VPEJgAH502otJqfu7sEk22nLNP9?=
 =?us-ascii?Q?XXuGdhxLf+3wOXo0hVD2bm+qWcei0V0=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: h+zYs2uzRc1r4BBSpVg6A2Zr/8aO+tADkYaYwEp2SnlwdWdfV4U844ABXcKG/63yq6qtJrEpDSXISCDQJV0c9UQZ3rUo5TNkd6/+YBznjSPnNqeDPHVHUDusdVzoircChY/Tc74Udr1EoE7j4fzk/7x8HiKWyFdx64juq0ZCxn9eXfbmx/GFzRLJ52k/LpIVZINapYjOoqS2t3O8D2xfF22id8zEgufVLGLT6JR3JkTHI0uNBVWtVBR39gZVQpPXD/MFi+HbcAyR+QtKXuWh3fRABBxt06rsyeb8PdH4IJ5mkrUszZoCckegTVbd9UtnBPPEOxQzTsGRe5aLwHMdAg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95ccf05b-bcd7-4e02-1926-08df578e119e
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 13:53:00.1908 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KSt3K67lbGzCR0E1GobxrFPPnxBsf2d68fRYGy4RDzi5TeivtYIfsyfgs2s4wXuW1yxMvYeA2UN5C1icg74iiRPmMZs7QDpNFv/DxVSJ2bM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6095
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
>Sent: Thursday, December 10, 2026 6:16 PM
>
>Thank you for your contribution! Sashiko AI review found 4 potential
>issues to consider:
>- [Medium] ice: unmanaged DPLL seeds lock state before enabling FW
>  health events
>- [Medium] ice: ICE_FLAG_DPLL set outside pf->dplls.lock in
>  ice_dpll_init_unmanaged()
>- [Medium] ice: ice_dpll_init_unmanaged() fails to sync prev_dpll_state
>  on register
>- [Low] ice: data race on pf->dplls.unmanaged between probe and service
>  task
>--

Those are not valid cases, as explained each below.

>
>commit 101ddcc1149dbb5694e13dfddd7c8e3864460092
>Author: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
>
>ice: add support for unmanaged DPLL on E830 NIC
>
>This commit adds read-only DPLL subsystem support for E830 NICs with an
>unmanaged ZL80640 CGU, exposing a single PPS DPLL with one input and two
>output pins whose lock status is driven by firmware health status events.
>It also moves pf->dplls.lock initialization to ice_init_dev() and adds
>health_notify_rwsem to synchronize event delivery with teardown.
>
>> diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c
>>b/drivers/net/ethernet/intel/ice/ice_dpll.c
>> index 935b3a22b6e12..7298f4101681d 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_dpll.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
>
>[ ... ]
>
>> @@ -5536,6 +5669,110 @@ static int ice_dpll_init_info_e825c(struct
>>ice_pf *pf)
>
>[ ... ]
>
>> +static int ice_dpll_lock_state_init_unmanaged(struct ice_pf *pf)
>> +{
>> +	u16 code =3D ICE_AQC_HEALTH_STATUS_INFO_LOSS_OF_LOCK;
>> +	struct ice_aqc_health_status_elem buff;
>> +	struct ice_dpll *d =3D &pf->dplls.pps;
>> +	int ret;
>> +
>> +	mutex_lock(&pf->dplls.lock);
>> +	ret =3D ice_get_last_health_status_code(&pf->hw, &buff, code);
>> +	if (!ret) {
>> +		d->dpll_state =3D ice_dpll_health_lock_status(&buff);
>> +		d->prev_dpll_state =3D d->dpll_state;
>> +	}
>> +	mutex_unlock(&pf->dplls.lock);
>> +
>> +	return ret;
>> +}
>
>[Severity: Medium]
>Can unmanaged DPLL lock-status transitions be missed because this takes
>its one-time AQ 0xFF22 snapshot before firmware health events are enabled?
>
>In ice_probe(), ice_load() runs ice_dpll_init_unmanaged() before
>ice_init_devlink() calls ice_health_init() ->
>ice_config_health_events(pf, true).  Any transition during that window is
>lost, leaving pf->dplls.pps.dpll_state stale until another hardware
>transition occurs.
>
>In addition, neither ice_devlink_reinit_up() nor ice_rebuild() ever
>re-calls ice_config_health_events(pf, true), so a reset that clears the
>per-PF health event mask (such as ICE_RESET_EMPR) permanently stops
>unmanaged DPLL status updates until driver reload.
>
>Also, ice_dpll_is_unmanaged() does not check
>ice_is_fw_health_report_supported(&pf->hw), unlike ice_health_init()
>which gates ice_config_health_events(pf, true) on it.  Subscribing to
>health events before seeding the unmanaged DPLL state on probe/reload and
>re-subscribing in ice_rebuild() would close these gaps.
>

Same as on v16. On driver load firmware sends the current statuses,
including 0x601, once health events are enabled in ice_init_devlink(),
which runs after ice_load() has fully registered the dpll, so the
report goes through the regular notify path. Firmware keeps the health
event configuration across PF resets. Firmware without health status
reporting cannot pass the 0xFF21 detection check.

>[ ... ]
>
>> @@ -5699,6 +5983,53 @@ void ice_dpll_deinit(struct ice_pf *pf)
>
>[ ... ]
>
>> +static void ice_dpll_init_unmanaged(struct ice_pf *pf)
>> +{
>> +	struct ice_dpll *d =3D &pf->dplls.pps;
>> +	bool notify =3D false;
>> +	int err;
>> +
>> +	if (!ice_pf_src_tmr_owned(pf))
>> +		return;
>> +	err =3D ice_dpll_init_info_unmanaged(pf);
>> +	if (err)
>> +		goto err_exit;
>> +	err =3D ice_dpll_init_dpll(pf, &pf->dplls.pps, true, DPLL_TYPE_PPS);
>> +	if (err)
>> +		goto deinit_info;
>> +	err =3D ice_dpll_init_pins(pf, true);
>> +	if (err)
>> +		goto deinit_pps;
>> +	set_bit(ICE_FLAG_DPLL, pf->flags);
>
>[Severity: Medium]
>Can setting ICE_FLAG_DPLL outside pf->dplls.lock allow a concurrent health
>event to pass a NULL d->dpll to dpll_device_change_ntf()?
>
>During ice_probe(), ice_init() clears ICE_SERVICE_DIS and starts
>pf->serv_tmr before ice_load() runs ice_dpll_init_unmanaged(), so
>ice_service_task() can run ice_dpll_lock_state_set_unmanaged()
>concurrently:
>
>CPU0 (ice_probe)                    CPU1 (ice_service_task)
>ice_dpll_init_unmanaged()
>  ice_dpll_init_dpll()
>    d->dpll =3D ...
>  set_bit(ICE_FLAG_DPLL, ...)
>                                    ice_dpll_lock_state_set_unmanaged()
>                                      mutex_lock(&pf->dplls.lock)
>                                      test_bit(ICE_FLAG_DPLL, ...) -> true
>                                      mutex_unlock(&pf->dplls.lock)
>                                      dpll_device_change_ntf(d->dpll)
>                                        <-- NULL pointer dereference
>  mutex_lock(&pf->dplls.lock)
>
>Because set_bit() and test_bit() are unordered and mutex_unlock() is a
>release barrier only, on weakly ordered architectures CPU1 can observe
>ICE_FLAG_DPLL set while loading a stale NULL d->dpll.  Moving
>set_bit(ICE_FLAG_DPLL, pf->flags) into the pf->dplls.lock critical section
>immediately below establishes the release-acquire ordering, matching
>ice_dpll_deinit().
>

Not an issue. d->dpll is set before dpll_device_register(), whose
create notification invokes ice_dpll_lock_status_get() under
pf->dplls.lock. That lock is released before set_bit(ICE_FLAG_DPLL).
The health event path tests the flag under the same lock, so seeing
the flag implies seeing d->dpll. On probe no health event can arrive
there at all, as events are enabled only after ice_load().

>> +
>> +	mutex_lock(&pf->dplls.lock);
>> +	if (d->prev_dpll_state !=3D d->dpll_state) {
>> +		d->prev_dpll_state =3D d->dpll_state;
>> +		notify =3D true;
>> +	}
>> +	mutex_unlock(&pf->dplls.lock);
>> +	if (notify)
>> +		dpll_device_change_ntf(d->dpll);
>
>[Severity: Medium]
>Can an ABA lock-status transition straddling dpll_device_register()
>suppress dpll_device_change_ntf() and leave userspace with stale state?
>
>dpll_device_register() emits DPLL_CMD_DEVICE_CREATE_NTF by reading the
>live d->dpll_state via ice_dpll_lock_status_get() without updating
>d->prev_dpll_state:
>
>CPU0 (ice_probe)                      CPU1 (ice_service_task)
>ice_dpll_lock_state_init_unmanaged()
>  dpll_state =3D prev =3D locked
>                                      ice_dpll_lock_state_set_unmanaged()
>                                        dpll_state =3D unlocked
>ice_dpll_init_dpll()
>  dpll_device_register()
>    create_ntf -> sends unlocked
>                                      ice_dpll_lock_state_set_unmanaged()
>                                        dpll_state =3D locked
>                                        prev =3D=3D dpll_state -> no notif=
y
>ice_dpll_init_unmanaged()
>  prev =3D=3D dpll_state -> no notify
>    <-- userspace stuck on unlocked
>
>Because unmanaged mode has no periodic polling worker and firmware reports
>transitions once, userspace netlink listeners remain stuck on unlocked
>until another hardware transition occurs.
>

Not reachable. On probe health events are enabled only after the dpll
is fully registered. Devlink reload does not make firmware report the
status again, so during init only a real lock transition can arrive; a
single one is caught by the compare at the end of
ice_dpll_init_unmanaged(). The described sequence requires the DPLL to
lose and regain lock within the few milliseconds of init, which cannot
happen as relocking takes seconds.

>[ ... ]
>
>> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c
>>b/drivers/net/ethernet/intel/ice/ice_main.c
>> index ca97908e43747..84f5fc2472040 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_main.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
>
>[ ... ]
>
>> @@ -4761,8 +4758,11 @@ static void ice_init_features(struct ice_pf *pf)
>>  	if (ice_is_feature_supported(pf, ICE_F_GNSS))
>>  		ice_gnss_init(pf);
>>
>> +	pf->dplls.unmanaged =3D ice_dpll_is_unmanaged(pf);
>> +
>>  	if (ice_is_feature_supported(pf, ICE_F_CGU) ||
>> -	    ice_is_feature_supported(pf, ICE_F_PHY_RCLK))
>> +	    ice_is_feature_supported(pf, ICE_F_PHY_RCLK) ||
>> +	    pf->dplls.unmanaged)
>>  		ice_dpll_init(pf);
>
>[Severity: Low]
>Is this plain write to pf->dplls.unmanaged a data race with
>ice_process_health_status_event()?
>
>During ice_probe(), ice_init() enables the service task before ice_load()
>calls ice_init_features(), so ice_service_task() ->
>ice_process_health_status_event() can read pf->dplls.unmanaged
>concurrently without a shared lock or READ_ONCE()/WRITE_ONCE().  Using
>WRITE_ONCE()/READ_ONCE() or initializing pf->dplls.unmanaged before
>ice_init() starts the service task avoids the race.
>

Not an issue. On probe no 0x601 event can arrive before
ice_init_features() sets the field, as health events are enabled
later, and the reader checks the status code first. On devlink reload
the field is rewritten with the value it already holds.

Thank you!
Arkadiusz

>--
>Sashiko AI review * https://sashiko.dev/#/patchset/20261209170838.657380-
>1-arkadiusz.kubalewski@intel.com?part=3D1
