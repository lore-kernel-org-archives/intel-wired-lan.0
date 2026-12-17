Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E15606A68C
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 08:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hn5WcxZH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kvWe+yvO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A611E60884;
	Thu, 17 Dec 2026 08:53:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id laBoCX3Zgcp5; Thu, 17 Dec 2026 08:53:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02B5360B9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497628;
	b=Da/afPlMNG6RP1ohKp5fUb/QbBgXctXqWEcXfIw31AdKUVygl+pCHZP/T7r5rf1aH1wK
	 cF+1vtEvb1DhH06FHZiKEZ8NQNeHCRpvuJk51ga/+e8B99PpC3svZKQ/OUCEYPKHi4nQ2
	 HsgsfKPVDlFWA8NdwQk/DQgWlI+1b64bo/ac76JgnhaZQ0j7jJ0g1elHSIQXJk83zeXOl
	 rNxAPlyzN0nGV16RANI9aEezfA8tzsd74/QgLc7lEnGqzg0zwQfNdyLn3sEjQgmg+8AFD
	 sC3JyAQkG09+cH4PNCY9VqYfGfHsmg+f3JK9kFEt/D2iY/d+GwKRAwJqwFUr0fKKcKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497628;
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
	bh=HDaz9lZiO368GS3Vy3v+tpSuYxHxZ74DJznEnhm1D1I=;
	b=d2NmurOMcwXUmRi4mDN1YGktz4qUqQBXWaGYMhMW90IvD1yRM68k37BHISS7PPRD54tO
	 zHzuBJsej4A6xNY5FWT3q/Guwx/M1H31B6uljcJV6OW5Z7ZeIeAoUm3HPPtep5vXlrM37
	 EK/i6OmotHRkoaTvLpyK3UPBWBkeA/iJZB5J/+4Ek7FXoxsELOF7ipKarM3GrmnANYnvC
	 OHl8wWepljPCGt+KFQBHgBd1AIKat5PzNF8GEAppH3BKU9LCYOKP2U33Avg3d7ZkXO0DU
	 5HRZYCbaI0EpINXqPtt/mklFLXBZdvvfgbc6sS/hMqwwH+Gh3cECT3zQFikphkX3YmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797497628;
	bh=HDaz9lZiO368GS3Vy3v+tpSuYxHxZ74DJznEnhm1D1I=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hn5WcxZHkwDf/9jDsyPTLHtHVfg5Zyl4XKjFe7qefaLcbHmmABL67tjiDWil2mrUt
	 +/G2o2xIsiBYHMguoSoS4poWNObLot4K/n41JZ8BbCIftbAGca8CJEaW+Ro9tKzg9R
	 7yiHGtKCoG4SZh/6wnmgmWTQIf6sXaCzjj/PHEBQ8AvweKx3dQdqdvnq77D+6Oe1Il
	 gWS5FpCPUoSPSkEPrVbtCvt4InoMm9g1x1QGqSEzXMxwSk7Ok2Kuj9kNWtT6YKx9i4
	 v/pTcr4jaPrkxrmLWserD27jvH/kqEKwF5xae46qYd90gwjPKn4BVUWn/z6t+/jzUg
	 cv7/gj/phcFUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02B5360B9D;
	Thu, 17 Dec 2026 08:53:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AFEC105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:53:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3BF5E820C2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4EuAWm8AIyA for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 08:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 692C58204C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.5
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.5;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=kvWe+yvO
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 692C58204C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797497626; x=1829033626;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HDaz9lZiO368GS3Vy3v+tpSuYxHxZ74DJznEnhm1D1I=;
 b=kvWe+yvOIBSZRrxKshYdpaJYMiY3t1qPkWzRVdHfmW0/2A9s2ofwkYmM
 nwBwJYg2h2I/AMjqnI/XYIAoa6lPsf00i1/VpTWxU4nf9J5fBj5PZhw6Z
 fX43YWaovhjr0CulFg27zCu0p4ueCfLX8e0X+lQ5yoXsjZ21JdDIxv2Bn
 2cV5AL+xkztLqKnKLSgj2c3GxC+2/V6F65G+vDq2+PL9GpMTTrugSqCKF
 5bYYzBy+0V51SOfxCwWnLefVwsnK94qn3RgeJCJiHjPdM049aXJO7B27W
 /Lv5OcbzF/NLa8nWiPcvlDfvq74hI7mXpaaMnyw+wtDIGEYNt+TyKIHgu g==;
X-CSE-ConnectionGUID: /wpy4P2DT5K0r4kZLvss3A==
X-CSE-MsgGUID: dxIcYq6gRKKPs895EXVZOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="776649"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="776649"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 00:53:45 -0800
X-CSE-ConnectionGUID: Mb66x6dhQl+U8U93Q+Qm9Q==
X-CSE-MsgGUID: 2yrChUe7SxiKhGeCPRfsQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18317265"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 00:53:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 00:53:39 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 00:53:39 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.26) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 00:53:39 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH9PR11MB126636.namprd11.prod.outlook.com (2603:10b6:510:3e9::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 08:53:37 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:53:37 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Nick Hainke <nick.hainke@posteo.de>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, "Paul
 Menzel" <pmenzel@molgen.mpg.de>, "Gomes, Vinicius" <vinicius.gomes@intel.com>
Subject: RE: [PATCH iwl-net] igc: return -EBUSY from getcrosststamp() while
 PTM is stopped
Thread-Topic: [PATCH iwl-net] igc: return -EBUSY from getcrosststamp() while
 PTM is stopped
Thread-Index: AQHdjf+CBbzsyKrEDUy+Lr2f1/LFjrdg696A
Date: Thu, 17 Dec 2026 08:53:36 +0000
Message-ID: <PH0PR11MB590262F4A022D6A6693E64E6F05D2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261217081946.2014243-1-nick.hainke@posteo.de>
In-Reply-To: <20261217081946.2014243-1-nick.hainke@posteo.de>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH9PR11MB126636:EE_
x-ms-office365-filtering-correlation-id: cc34a17b-92ca-43f8-12ec-08df5c1b3d28
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021121427099003|261021135927099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: KNnw33M7AdQi0N3Jo7NE5E4gq+YHNwOzrBEt/5sq9w9VAU3KhYl9YR8Y/nmkFSmD0g8Dzb4/73MBonnfP/Zf7U+bSTPin7l2bqKkn9KUAQp/RRc6y5R0aDtDlS3eYhJgdMDy+9pK0cRbt8gnQ4Ca9SG+b6j7kSeCYXBlij2xxiT3kcQigYZyURsg1Mz6XNPhyNJoJiPNbMKX6slusZArKVshGHX3LFVqpFW3gAC9+TPQGinz3IOlgSVnP+wot2ihjg/v6y9nJ64lsysa/C/u9kkocslAY5+H5CZHTT/sTl5RJ5OzJnQ3TgLZWC5RJPJfHXeMR17mQ2hhBppMEO4i5jy+mAJf8jIgkGz1hF8SQjeIn5gyz2T7cQEHmy3qCkf8ztSiZfxKB7lxSvBQQXpDlxIGJDXZxZ52jLvEnwjrWH1w/JqUvaBq5VFY66zwjyPt+8QUm7w0trh6ag/SU6Vp+iRuYE2td+OVOR0payiwvQJxK3GjP9AMShdR/SRs4jbegP3XICiN+dBxFwPzkylg1ExxU21rm02lAWaHHmvin0a0W+G0fBbuh306oU4W/W/IJ9W0ki+FCoZximB35f2ZSBDgudw+XK85ZvoCTfoUvnbzQfkvROWOAPwKL5qiTH2pKRWkVBMuRYpiRLXx2lCs/jnq4zbpBhzxaVZgcoMOGFfRes5bdkeaU9uQrA+lV5lzJepGzbMDN4mHwQlL2EPrLIebMLJO/3E9LRMjaRJJtas=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021121427099003)(261021135927099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CBzaShepCk5q/JOzlNJ53dTb134lhNtkfEh/EaTTcZ5Vt8MVz0GMWgxz/STO?=
 =?us-ascii?Q?4IW1iDcgpevuFwzah7ETjsozJpoFVadq2TrOw73YjVtndqnGA1Bcs3qZq7RY?=
 =?us-ascii?Q?ILajHSUJBmptw84K6jLoomoqCGnfH/pDulF0AQvwdJGZC8Gub/r+txx1aFY7?=
 =?us-ascii?Q?8XgS85M5pYwrkN05QMGo42y8pHyZlVMUJ4NnI/O5HVbpe9JcA5sczlIjI+He?=
 =?us-ascii?Q?L5YrLnJ9fT1Y6Vnyl2KX7hf4j5Tsx9UGdQYeJFLJr0V2wy074zcJZ346p2AD?=
 =?us-ascii?Q?XKKIj24AL0Cv3gU7BcFAA5l2M0yQW0DETPIp+6buYpwqT++tusCYb1WDHMLN?=
 =?us-ascii?Q?RD7CHvO6q68rNsbWT6mtVtvlRKYkAfPbu48oUEaYr6tFWSmxEzdXpszhiqZ3?=
 =?us-ascii?Q?kLExMAinUJeiaPtCcWJ4+3M+zDgNTyURjKtOOqx3bWTTadVRIUaKpNixlv2Y?=
 =?us-ascii?Q?7iOqYwfZex1Z1wC3a7weHqekHuixEEYFCP6FOdshvYlv/iCxyBP9dB85ayW1?=
 =?us-ascii?Q?8uMiPys6mW0qS1BCcDrDgjN2hCs1hRQfS/AdXOtMOIQwjCn45ciaGUeVk4CP?=
 =?us-ascii?Q?mpvNN5dAzEEdc1Ue8wnpN40UjPgNYSmT+wZewMeEBnC/s0mdddYJfj9GMPRq?=
 =?us-ascii?Q?VSPmMidvpMW+E0B/UPX4xd7VrRgIatRwnz4POB7SochE0pOfQSOr83W0VJSe?=
 =?us-ascii?Q?+UWVh1m5o+sV4oNFeU6t360vDKarvGaCCcO3GdeldYNME9EXaHkzSuOvmygh?=
 =?us-ascii?Q?Z1HgbTsmc8h1LeJww+lSAvLrA23b+gvxfxGZAfQ8v0M6d0p/LacRhisRsPz/?=
 =?us-ascii?Q?j1FxxMgPZqIEJOrkaoJsErYcaKye8NxfQKPDsXdikFSCIXBgcoe0WUj447kv?=
 =?us-ascii?Q?IlgKSNoGxqj31p1XFcT832IPMjAUQMzK/DhNrpC1PHECt8hdGGaHg2MPqvjr?=
 =?us-ascii?Q?j7mANW2Bypb2fM9fPLbo1cM91Ggw3JLbnAgLr/ZpG3iRnkMBPX2Iz5/3dROv?=
 =?us-ascii?Q?kR6flNgy6wu/5WUhjEDPtnA9fo9IOg5EcrlxMeXc9ZNRHVCZ8FsfS6OEsZ1X?=
 =?us-ascii?Q?RJXaCyw8ZRP3LmSb9KE1JtJmyeuCuNg0fazx4SE8S1AMWn2HlByTfbYHM/ED?=
 =?us-ascii?Q?ho+lMCGQpM+kYKiTvV9rIWKandkm4n0kbHAkP3EzQnKJ7Ox5A2f9EKuNwbFI?=
 =?us-ascii?Q?vyGHU5i+1ePhC0qzZ9Ww+rb4csYZzLcYMfqGECX2AhGMrggqXtfisr8EoyTo?=
 =?us-ascii?Q?tynmGlEQ0BsTIASubUb5v18SOrw9dSdsoU0UgTISTe6bEh+nJ+cCreqotOOh?=
 =?us-ascii?Q?OPxObS7wTOV8lBaunBrfkbQXdQEcNOne6L3vyjyH1BAJszwwQdwe5VUa54kj?=
 =?us-ascii?Q?aol3LaKO6wcGnkfpRaFWEwC363l+oYa11u5ZkP3hWy/672EmgwFNbLkKbpMR?=
 =?us-ascii?Q?ALrCjsWOad/r0vnnwJbyqWPfKbOtczHHETaLc5JIIoGggHReEPVFeMxjO4RO?=
 =?us-ascii?Q?HQ79zwlxKwPjNMgjIVmpfGziNG7Rqy18ryDzLa6Sv/RrhONjG4/j46VPjPhh?=
 =?us-ascii?Q?oh7Xm5MuxlpPmbNSy5S2KslRujZdo4uZTzRuLPpB7PvG6SdHLnDfVaV9d/Jo?=
 =?us-ascii?Q?ALnbneZQS+Owb61YncnajumU5mf/2mqvsTbZjUpm7oFXrmnVxJTYfIHUs0vu?=
 =?us-ascii?Q?Zd1lnNDaXEk2PjWOAWBOqb06DCToAjfOFTjDGJc+6ETvWfjKl6iBxYZ4TyBT?=
 =?us-ascii?Q?lKk4Go2v8PR6YOFNOWt1LHNEm6GvSaM=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: LE3hFui6i0w15Ir9lGjHfUkUfqg5rYUm2/NJww/s8xdNFDzwn9PC8AEMq5+XH6n0FgAxoFAebNEkBJEZyzdM5XjUVxYKKjKzS/QuDdmR9+VhIP2aTRakXLKTiPnhWjS8ZVt/xSXTUz8ZDB2+PezuFjBqI2078ALK5lH0KXDhsy2xckVFIWBp249f056050YqwMmrOLv9Ci5wETAjVn1LjMnal02jeZ3WQEb9uk47GxqJScoUNosK5ZglRjikN/FFsw407PjXV3jIDcqbIyuLkQ01OkOlmsS2kbOSwsY1rxCIgZs37iGRI+Z6NOoHrW0YohZQStYXQPR9wMmqtTQv1A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc34a17b-92ca-43f8-12ec-08df5c1b3d28
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 08:53:36.9323 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QcxFruFpxGI2tRNNukyXUn0TnM0a6lPqzdx4WIUD5zWyFyk6IbXDQv1Qj6roY+eUpphgr9zVLoLEzDuAUB7AO4MJ2QgGmbempwadnnmD7Lw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB126636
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nick Hainke <nick.hainke@posteo.de>=20
Sent: Thursday, December 17, 2026 9:20 AM

>igc_down() stops PTM before it resets the adapter: igc_ptp_suspend()
>calls igc_ptm_stop(), which clears IGC_PTM_CTRL_EN. PTM stays off for
>more than 10 ms, until igc_reset() calls igc_ptp_reset().
>igc_ptp_getcrosststamp() takes ptm_lock, but it does not know that PTM is
>off. A PTP_SYS_OFFSET_PRECISE request in this window triggers a PTM cycle
>that cannot complete, logs "Timeout reading IGC_PTM_STAT register" and
>fails with -ETIMEDOUT.
>
>Switching a taprio offload on or off schedules such a reset. phc2sys from
>linuxptp exits when the ioctl fails with ETIMEDOUT. With 325 of these
>resets in about 12 hours and phc2sys reading the PHC of an I226 once per
>second, phc2sys exited 14 times, each time within 40 ms of the "Reset
>adapter" message.
>
>Record under ptm_lock whether PTM is active, and return -EBUSY without
>touching the PTM registers while it is not. Other drivers return -EBUSY
>when a cross timestamp is temporarily unavailable (mlx5, ice, stmmac).
>Since linuxptp 4.0, phc2sys skips the sample on -EBUSY instead of exiting.
>
>Some callers of igc_reset() do not go through igc_down(), for example an
>ethtool or MTU change while the interface is down. Stop PTM in
>igc_reset() before the hardware reset, so that they are covered as well.
>
>Tested on an I226 with v7.3.5 by switching a taprio offload 200 times
>while reading PTP_SYS_OFFSET_PRECISE every 5 ms. Without this patch,
>every reset caused -ETIMEDOUT and phc2sys exited 13 times. With it, there
>was no -ETIMEDOUT, every reset caused -EBUSY for less than 50 ms, and
>phc2sys kept running.
>
>Fixes: 822f52e7efdc ("igc: Fix suspending when PTM is active")
>Signed-off-by: Nick Hainke <nick.hainke@posteo.de>

Hi Nick,

Thanks for the patch.

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
