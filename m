Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C5D606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 14:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gnuG3QIg;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6hhAvEp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 291E780BCE;
	Tue, 22 Dec 2026 14:07:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o3ziMt9WtuaP; Tue, 22 Dec 2026 14:07:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C61380BE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797948469;
	b=GvyAj7cOEmUSqz0h+7MsctoVf3GLSRTAW2xx9Q8muxVbvcD6Gd8RBpmwtljYxIDIrF+n
	 XLSC7Jp6KW3OvXcYU/H6CBSRJCrrpmBYqvUNnGGQtNU+71XVS0lUPLcTFqyZdAHsW5jDE
	 PnPSrQE9Q5RPC2amKElE1Z1SFyBZhm+pv/G+MC8AjhtpksCepbX+lUXr5mIpPBs7ExvQ+
	 cliwu8ajDHHhp9yxbJlZxv0QTOkTDZOUYD1htikRNceGZ0FpgY9PUqqqUdOAccN0kQvQ/
	 oom0Fh8h/nbD/1rLi4bAvso8OZUfyCkl3a9P5UC8DJ95RraCVd++Lc0R0lbmWcJhn1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948469;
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
	bh=qxqO204cUX1w8J8YHVQ8DSwT220Lzpw9SgKUbWV5YVw=;
	b=kyCWHyiq51h/UoTofgNjv69FfwLnSylAGnon1G9Tu1I7MoENHEFqoxA/wOud7c6CRMPC
	 nwlCsS220IBW2Y+dGeoyjiiqQDNfxiqk0upabVVyOK/0mhjvFxRcVC6pjxPzOfm1XD7zW
	 KYu2FArS+hGUfQBTS0eDUQKQZKkZ+ehRoxzNx/7y0CQ5OyOnJKLS1tZgBRxItZDrW9GnB
	 EhWsbOPZhsSsanNw8lHtjGLbwfYe85toVGLyvDQlCG9FYHR8c1owba36Ttmbp0h8UDyEL
	 ca04PcLyP8v/E1RjLgsdTw5Ln3H5lOondLomVh5e3o6z5KrrgRgmbMwel5CX0fTF+9g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6hhAvEp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797948469;
	bh=qxqO204cUX1w8J8YHVQ8DSwT220Lzpw9SgKUbWV5YVw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gnuG3QIglOSFnEejrb0qkMb9HIM+kZdTIroOH52orkPnbL8biv/vD2V/guOF8+G6Y
	 arz/sOKefRvfoD3lIRyYaGQwIVw6XqM5VCkZ7ujL7aVLAiAaewSNhcuHq0xwyagJu9
	 mhkQF2MEDu1FPo9PwQi5EKt7Gig/VbX0dygscfKxdIGrmK3mFBC0331MIklCgf4ZrF
	 mJGAyaJzrTy2Pl4XFKmqWvodX6d+F6wPVH88HRXVav5nS34EUEqAxu3dy0Il+0oUtj
	 PFvca5KTgpxZeL8gxDAN2kLEoxYI+5vnhJbysiaLp081Itru/TKdY0GGNzH4I/CrrI
	 awUtJoOuCM3vA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C61380BE5;
	Tue, 22 Dec 2026 14:07:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4951DF3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:07:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F5E680BE5
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:07:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P9ugWyw47D_m for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 14:07:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5393780BCE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.5
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.5;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=I6hhAvEp
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5393780BCE
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797948467; x=1829484467;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=CjsAv2qw8gDIKawUvj42TB9EF+ECod8aBZ66lc+KUr8=;
 b=I6hhAvEp62XlM/MM2Q7J7oWL/rO31h93jF3NwmxCthu0GKMk0ahTVWLX
 m8n18d7PiTpd1yNJ3g6d6UC78U2+qz/Ps0R7sDAhExBS5g65qrqsW6LJY
 WUx1MINkjU4tBRPS314ZUkBuB+FXLYurZxH6pCWvPoZLjRbxtxzC2ru3/
 GuioJITKLmFDs9tJbAsgHRZ5H93VINgN31lD2lY1NdosW6+i0CNT3AoZk
 1p82tulhigXUdhRxSxTRZXkZ3aM2bMDpIu62hmVfsauRkW9Zez5XX9ENe
 ynVaevbTKgHsZ8cqNyToe5hzLPLQYnRHbEagOymkpZG4uLgiz9IIgYYq4 Q==;
X-CSE-ConnectionGUID: +f5dGrjTSMG9brNb/S9waw==
X-CSE-MsgGUID: a1E5w+S5SSiXoP/R03ZSMg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1017806"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1017806"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:07:39 -0800
X-CSE-ConnectionGUID: MgGPJjl+Trq82AjYAylcqg==
X-CSE-MsgGUID: EOob60PBRF+D7RapBNLwIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19597128"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:07:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:07:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:07:38 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.12) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:07:26 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SN7PR11MB7537.namprd11.prod.outlook.com
 (2603:10b6:806:348::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:07:23 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:07:23 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Luyao Bai <bailuyao1997@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Ahmed Zaki <ahmed.zaki@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Simon Horman <horms@kernel.org>, "Samudrala, 
 Sridhar" <sridhar.samudrala@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter
 limit is reached
Thread-Topic: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter
 limit is reached
Thread-Index: AQHdkhrMOeMONA1D9E6xuZK+CC3kKbdpF0Cw
Date: Tue, 22 Dec 2026 14:07:23 +0000
Message-ID: <CH3PR11MB5668954D61EB8278F4D4A44FFEE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261221235625.1020881-1-bailuyao1997@gmail.com>
In-Reply-To: <20261221235625.1020881-1-bailuyao1997@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SN7PR11MB7537:EE_
x-ms-office365-filtering-correlation-id: 6158bf64-4a27-4b27-0e20-08df6034e678
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|7416014|366016|1800799024|10067099003|261009223027099003|3023799007|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261022075727099003|38070700021|11063799006|56012099006|5023799004|6133799003|921020|18002099003|22082099003;
x-microsoft-antispam-message-info: ISPiXXov1iyrhM+SCP2AY5qViL5dGq0wO/t8xZTDqI9s8e/ZPflc21GdLONR2zjqmcu+eCETp8KKrho0f5zHL6XvmOqVV5GwTQ3nClc5ABvJFxH65shc4HyxrtvgEKdW6pXFLi9JGWelQrnllzGjf8QyO5fIgKD8dfc+Idf++bjhtj2GYuDCzug00bjRO0ZuMYGtWmhwok4j5a4VpZkmPOzs1i1aSNKrfz5DBERKHeot4m9I4L/kMLhG/w3b96TvAm0LQS1gm8KVzdwhJ3Ywv2BMGqO6nt0TFgI8tqNbK9F1CGkEgdhFfFb7ETbgC5eupW+8aE8mj24TBZuCQcMXoAmBphHKguL2Ls+/Og/sE2ZVe7apcP1KcYnCDNx0qeR3FGre8bzFYjLExh5oI/KJLLu7OXDP9HvHn4eybRADT1Uw9EGtE2+Q3SqKUvN+viP1+OERXQcCB9y/SjexCAAuOFLRjBN64xB3P2XcXeS8BC3ZEENhLRIOAgAZ6+4BEZ8PK0twRkwcpBEMPETjYG2sBFrivva+rnGVLConkUquI5RtrvpmTTmKv7azY5q7eqPD62ye7bi24PrLjEAj1eUix7ROckXGeOmbIogN786+eD/Q0WmM1TZwpfIyftTq1Twe71+gBZxjlQ4xzNKTqYwXcnI4xdEz/61tw6dJUOhCWu6Ji4mR+C8WFApu6LfBhgBIE9hpkdXMM3kXYzd8kf/TyVpJF5rwPvH7DannbwA8J1PBR1N11osiKkQyOkl5Zh7x
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(7416014)(366016)(1800799024)(10067099003)(261009223027099003)(3023799007)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261022075727099003)(38070700021)(11063799006)(56012099006)(5023799004)(6133799003)(921020)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XXQfNINpjpEf40VJc32nOtQ+qxuyZGCzPCoCHQPgWPllUysdcf2snabw435M?=
 =?us-ascii?Q?u1dQkSOJB2zD1ViMJSIweea/GyEVk0qdKR4wu61GQ2mdtfrT/QOySK50aNAn?=
 =?us-ascii?Q?Dzxb6HMtpBPVAndm3MI07YDwYV2AhLHhHgSwetSBURILb0fwI+Uz8dt4pRZR?=
 =?us-ascii?Q?rEQWp/RKcvLX7U2tn09Pcu2+i6N375grgxLMDJlXhVXY4tRrGOW/zdVkfQw6?=
 =?us-ascii?Q?fiscAcewluL332JRt2/y7q+JRBuCMaYSPyBFwUjAjY5rG/rvt+g13X/UEHNJ?=
 =?us-ascii?Q?fwSF+kJ70ycXRx8NvVjBdnUbsfw9kj6aNgWB0XIc4f2nHJ6KRvIZWDGOIq2T?=
 =?us-ascii?Q?tFyawPd7rqQzXOVLZnuj66Pqj13Ixj+fDr07zKh5Tu+Kbw76qfd+2SMhGN/S?=
 =?us-ascii?Q?Si75kMJoAxl6rVFKEieMQSlCyaloadCZA0fuh6Q8C2VwG/vzO9am5HtPXWDc?=
 =?us-ascii?Q?KJV4ArXR9MdGmQeB1qpFiYsvcy4syuPNUYkB8i6OoLd8sIwBDdiOuiF53W0+?=
 =?us-ascii?Q?8JPZoO71XKNBp6DsIwWDeMAsYfBCbxWsUdXHMOL4BOes1Ey30ilwj3KSxjeg?=
 =?us-ascii?Q?SYdReZz07bM7QIBmnNDM6TaP97/4Tg7ISyEU90EDchXBFesYoha9jq2kFwD4?=
 =?us-ascii?Q?Q/DRVPGI7v3CcHi9Em7Cz1Y66a+DwVllbO/Drd8F890veslH1a9hU++9NWWT?=
 =?us-ascii?Q?tQBJLEK1qoEHCMTxnUr9zETNmE4WLxBFXrX6W8ZifWrEVjvnngmRH9DFtl0x?=
 =?us-ascii?Q?FnAcgC5UiqbszOO1gAc4R9In2IbaXN/snaSbQTtrC7jGfTzDHtJfeVrb6lz3?=
 =?us-ascii?Q?qOd9BEImA3yGMZH/yyC1eNsnuypnpajN73lQMPLvRk8QCzaucNZsfSX+iaRy?=
 =?us-ascii?Q?FLwjWaBBpVJiFhJPS2e2rI7d+0onMR9BL7OOpbbqHZwHebWIZFUvYexfU6iN?=
 =?us-ascii?Q?0H3DjgkW/mp5xcAKpvuWH0FrHp1kqT7a1SQ+AxXcuyztyX/aLwGCL0TbgeM+?=
 =?us-ascii?Q?pk4M7xFv9qeq8Z+xy1jqVpwSTePkTtFZfelLPLKt+MO63mGqPps2/CM9rx3O?=
 =?us-ascii?Q?alpfAQGrno407n8INCBJd7swYtD4WpX/0yVqCWjfT0EaVBLGr3cc4eC8rtSY?=
 =?us-ascii?Q?gW5ZBlYSY9bRejXg1Yxtvip4FvDAp4UEfW/Vbr6mNMZEKjCWwT55HLk43VAo?=
 =?us-ascii?Q?pFTXeLqOmP2CIwpeTst1azPVQmmNl0cgB2Y1bnFsmvqglEFUP75yE6Nto77e?=
 =?us-ascii?Q?98M3gP05u+HClCWlQ6QPPv35F4qHltzurUNvilOP8rkyNHNv1oRH7Nd95EoO?=
 =?us-ascii?Q?4Vjv39VIKzpe4rUqbMyJGeNK6CKScqB+Dfck0IK3v3vPxRecM2NqibGxxLJ5?=
 =?us-ascii?Q?RtZ7KoEZJ3axa+Sr6pIh6TOeeNJCfPtEXueb/wdG8gbOQBTqKhGDBtRslt+D?=
 =?us-ascii?Q?90zpkWgJY49eCIF/41OC6EWrg2NLfg2QhyvQ154aFqB3kvIOQi+8t5Hz93YC?=
 =?us-ascii?Q?u73IsMLC8mTpaKnHtCjk38BvMrxEVWX0SproM1EpBg47mH1DDbaV6JV1+HOT?=
 =?us-ascii?Q?gw0j6bhLTWGow0UNiCDpNEwdIIjczxDwVTnFeVtWMFStm0vcAMsAk8vLeH4W?=
 =?us-ascii?Q?2hqcgUoxnJAFlaDWKFKhXokbWadx51DEh41E/l/KWG5/jQI3mb8cmkHTitAO?=
 =?us-ascii?Q?yuBv83JJJPUNhecYd7vFsx2nugCz1O5w+UGDXLdRq3bhtTgvZdwV+EdDl0iX?=
 =?us-ascii?Q?fXiFdsATYmJ40IS6Otx1X24EizKCIxw=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QyZsbPtftKE5ht6mZuAJ2uti8lSb2yinRdaOmSiaWMh0pAFiTSN77dFaXL8naoCKf0rzhOhsSa4YM/ezkSKc7KYJZFsyxjTvZO9PlMVHaIg82R8Cwdb6t2Oxwv3Ygs46NYAc7N4dRhMIfASUw8dh4pKEDKCAodaJlTFHtjnXCtViX7g/BLREUdxfO2jZ1L+Wh4VlxBWTS0Szfpa7aEYaSSovXPOGbUJ4eYCLBnx49YI0TIBLXiiKTQQJP6JtHus4B22P0ODHzSyNTpwyxwjw+gSdjCKP431KdUZx6H8N5+EqTp8cWCcV3TWOjr8bc8O7cPp//4lBLCRGhQJPKENIxQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6158bf64-4a27-4b27-0e20-08df6034e678
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 14:07:23.0247 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 62f9vCCcJvwJzPW1u94qHXzd+QgOYo0phRpa5jOaxz3Yfrumg3YSlOCMqq+xWBJA40jmbOAaRbD66xW9iV6AtO/I8gTaGRVjz6g7QNGBbLw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7537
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



> -----Original Message-----
> From: Luyao Bai <bailuyao1997@gmail.com>
> Sent: Tuesday, December 22, 2026 12:56 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Keller, Jacob E
> <jacob.e.keller@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>; David
> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Ahmed
> Zaki <ahmed.zaki@intel.com>; Marcin Szycik
> <marcin.szycik@linux.intel.com>; Simon Horman <horms@kernel.org>;
> Samudrala, Sridhar <sridhar.samudrala@intel.com>
> Cc: Lobakin, Aleksander <aleksander.lobakin@intel.com>; Fijalkowski,
> Maciej <maciej.fijalkowski@intel.com>; intel-wired-lan@lists.osuosl.org;
> netdev@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter
> limit is reached
>=20
> iavf_add_cls_u32() allocates a struct iavf_fdir_fltr and passes it to
> iavf_fdir_add_fltr(), which takes ownership only when it links the
> filter into adapter->fdir_list_head. When the flow director limit
> (IAVF_MAX_FDIR_FILTERS, shared with the ethtool ntuple rules) is
> reached, it returns -ENOSPC without taking the filter, and
> iavf_add_cls_u32() returns that error without freeing it. Every further
> u32 offload request on that VF leaks one filter. Without skip_sw the tc
> command still succeeds, because cls_u32 then keeps the filter in
> software, so tc reports no error and only the driver's "Unable to add
> Flow Director filter" log line shows that something happened.
>=20
> Free the filter on the existing free_alloc path when
> iavf_fdir_add_fltr() fails, as iavf_add_fdir_ethtool() does.
>=20
> This was found with an experimental script that looks for functions that
> return the result of their last call directly although an earlier
> failure path in the same function frees something. We wrote it for a
> research project that turns review feedback on earlier kernel patches
> into search rules. The hit was then checked by an AI code review agent,
> and I confirmed it by reading the code.
>=20
> I have no VF to test on. I tested in a QEMU guest on v7.4-rc7-58-
> gdb76e4b3b62c with a test module that builds a struct iavf_adapter by
> hand and calls the unmodified iavf_setup_tc_block_cb(), the callback
> cls_u32 invokes, with TC_CLSU32_REPLACE_KNODE requests (one
> IPv4 destination key, drop action). After 128 accepted requests, 8 more
> were sent and logged one by one, and then 20000 more; all returned -
> ENOSPC. Without this patch none of these filters was freed (2792 bytes
> each, from kmalloc-4k): over the 20000 requests kmalloc-4k grew from 288
> to 20288 active objects and SUnreclaim from 11692 kB to 91772 kB. With
> this patch each one was freed before the call returned, and kmalloc-4k
> stayed at 280 active objects. Not tested on real hardware; there the
> path should be reached with hw-tc-offload on and more than 128 "tc
> filter add dev $VF ingress protocol ip u32 match ... skip_sw action
> drop" commands.
>=20
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>=20
> Fixes: 623122ac1c40 ("iavf: add support for offloading tc U32 cls
> filters")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> ---
>  drivers/net/ethernet/intel/iavf/iavf_main.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>=20
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
>=20
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
>=20
> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c
> b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3..e5b01927d435 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
> @@ -4344,7 +4344,11 @@ static int iavf_add_cls_u32(struct iavf_adapter
> *adapter,
>=20
>  	fltr->vc_add_msg.vsi_id =3D adapter->vsi.id;
>  	fltr->cls_u32_handle =3D cls_u32->knode.handle;
> -	return iavf_fdir_add_fltr(adapter, fltr);
> +	status =3D iavf_fdir_add_fltr(adapter, fltr);
> +	if (status)
> +		goto free_alloc;
> +
> +	return 0;
>=20
>  free_alloc:
>  	kfree(fltr);
>=20
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> --
> 2.43.0

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
