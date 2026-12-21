Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3148606A33C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 09:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NRLN+gXO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jfWwN2eb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CC0A60622;
	Mon, 21 Dec 2026 09:34:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pms-ARP4nYtX; Mon, 21 Dec 2026 09:34:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9E67E60629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797845656;
	b=CnpSmqwm8joEpMFrzH6vhl+fw3todBXNugGKQMUxRyFaFgB31QJCGSbGCd2cbL3HqLv6
	 LzYiXl+BVfhDw1Qdco6xGw+B4yzldnGawhjtYWMLyI52Yzqq4E/733oZUnkHdg+djyKp5
	 LP4lSE27P1qzj9Ee+5lrVO9xAg5UYYr3PqfMdNBHT+UV82OALYO/26zQ+I7k37U79lZIh
	 U/uXoO3Fwv1dC20Y7g2bHmmHWESzAeLDJy7VM+CPIfVFhGEaFz9vtB3t36xlzftklwHjG
	 L+d8dZWses7dFcjoX3d14U66hRpoEn/6OczSJXEIBgtTShqwBtaSvVq4l7JcQS2At7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845656;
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
	bh=K9efAWQAw+vXEIprHdp8RLfINKTgHQEXzP1I2lJTjQA=;
	b=i7dX5TT9Eg87r8+DeGlkNMG9rVKzAuEDucGfVLTcQI1xvnPyQd5Vk9nHnh6aW2NOrabb
	 nsTEPZfZDn4U/VNgvk49UtHE0+a9RMjP0NyHDcjj4nnL3TojUABJ2pd47CLeWHxujLoW0
	 Jbz74FfJy5B+pdb8YSAhnsZBTSylaO/ZiwNCcaZp2j4SyMC0NFXOsiAS2fctXFMzny9ti
	 JMpfcrPndGPwMFCQh58eencalQR3UGI3Ezf64hoha46zFg3HA+khefdYAuXJh2B4zoUAZ
	 9hWodIbqcFJ9WvKxPj679WWYxV/LUUoZ2IFsDdPViskh0UhB4vM6D+lF2cYuwx3mwEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797845656;
	bh=K9efAWQAw+vXEIprHdp8RLfINKTgHQEXzP1I2lJTjQA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NRLN+gXO2/a/X8bdErqtEgHJy1wlTs/wkVM4iK7UjArzoP4YJL9RcczywYInsyKcj
	 89RkgxYm3g39/afc3aYaidkY2Yyl7wf/Aj48ebNdxNMmcTPrM609LNERDE9P0h9+o0
	 jxdtiaCk0kpXT2H+QHQmZXPhkVjFRSjvqZcjDu0XhCI0Ru1s4bksNpGYIFcn6LuDIC
	 wyRaqzmBvp/kparXtelrzEEg9IkfCam3TqIQ//ersiUg3uGAC+QaKTidduGfAGFSAC
	 2uSIa0Gmw8yL3Ttg0A6PHI44MxiZftPLvi6MCmkzH/c5SrKjYX8zsqYu6VXb8iQjXl
	 E7BP47uDXd/xQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E67E60629;
	Mon, 21 Dec 2026 09:34:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BA04D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:34:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5D0380C88
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X0-w_uG0D1tF for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 09:34:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 76ABD80CA3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.9;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=jfWwN2eb
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 76ABD80CA3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797845653; x=1829381653;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=K9efAWQAw+vXEIprHdp8RLfINKTgHQEXzP1I2lJTjQA=;
 b=jfWwN2ebEGT3Ly4lt9WhtaHaNHXBWLeGWnV+rnnPzxOMTDXqlCdeRG1t
 ZUu7ScY2q5SXrXAo2DfVUxyLBpU5YWqYmNqOIhap0S7ip+c1I8krqlfx3
 W9piTLlQTtVdYBaVljayaN04PdBdMYvWboA6vNNc4o15pArteScZ+TWlI
 cf+tnb856kROS1VLeNWNN60WN07jc/tIU5QlUWnVCPIqEAVj+fNCQpgXm
 0ij2Au/dCyMzDpGbmUdLl5Wn9vi+jBRxgkIRh3O8+WOIRJ54PBSKnixek
 58f3GZdWk7BWTy/Hiq4Ka5XS7htjJdBdpPr/dIObn9BdcK4qsfZffNwzI A==;
X-CSE-ConnectionGUID: 8WZVlZN+TVqvldyKxRvaQg==
X-CSE-MsgGUID: GQFx/iHQR/K2z6/K8IjFKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6865746"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6865746"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:34:12 -0800
X-CSE-ConnectionGUID: eN8PnUQJRUCWn6cJUUlmHw==
X-CSE-MsgGUID: HkaVtr50QuyV6H8nt+FqQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20394186"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:34:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:34:10 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:34:10 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.26) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:34:10 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by IA1PR11MB9496.namprd11.prod.outlook.com (2603:10b6:208:5b3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:34:03 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 09:34:02 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
 <arkadiusz.kubalewski@intel.com>, Harshitha Ramamurthy
 <harshitha.ramamurthy@intel.com>, Przemyslaw Patynowski
 <przemyslawx.patynowski@intel.com>, Avinash Dayanand
 <avinash.dayanand@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, "Mitch
 Williams" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net 3/5] i40e: fix SCTPv6 counter when a rejected FDIR
 filter is removed
Thread-Topic: [PATCH iwl-net 3/5] i40e: fix SCTPv6 counter when a rejected
 FDIR filter is removed
Thread-Index: AQHdkPjFKFAunwN5BUKUsEZdF+rmTLdnOp6w
Date: Mon, 21 Dec 2026 09:34:02 +0000
Message-ID: <PH0PR11MB5902D6B3F67A9B6D458820C4F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-4-jameswidner2@gmail.com>
In-Reply-To: <20261221030835.2626358-4-jameswidner2@gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|IA1PR11MB9496:EE_
x-ms-office365-filtering-correlation-id: 38adbd35-d224-470c-717f-08df5f458ccc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|38070700021|10067099003;
x-microsoft-antispam-message-info: YJTs6UL42OWGHikal0TMN+koRTuzIduR94howLnsGwTCYf72JsEo0RJ/00NjEKYCrXPWh1OkKFIlIN3LYfd5zQQXwB09kvZZcQSW++26X1mnUA7D+m2PR8OleouUYq57SfVptqp1DRj2F5Q8F9KXy0NjjPVtFf+RKaEXBfq5SkSsMfgtArZVf/SvG7Tj0lwlKfu+5hGOzRyzzLl50HVZJ1F0prniXDCs9+euTKoxjjHUaQ57A725r0BQhVtugpnsRz+kczJ6ZKhPgUIwktW/cPXtRcQjQTKuds7LVX87ytV0N4ZKva/REmk6oronoonQoavSjU7lBsN8oTC7GTrPCX1qGBld8t8eMboWgmwREYxSNWYC6BtjrnWqNImXw8oN74UnvqxIRkQU50nRs/SrgEdk6F1hGJMyDiS9AEnWDe4/VcmDIdMfOQbxf8ucvEciNK1oi4j6WsmJaUC0Wa1mkgTg8xr3xYqDxJCbC4fMSN7FoHy6QUJinLjp+DC04t6rv4BfZxS0EsWKWML6UjgRFTtiMYz2wTlj9Ze/ZkmuG0Lhrv3MGkTdusRuriVNxXW9E3lmbq5wpswJ+0lWf6sAfHR3N3JcG0FYPBFzwLb3Fb61kzBG6buF6ZiZyE4grHO4hYkA1g8mR6G/GgQ60uoyP2oFysGrHcvM40/FFTJcM+4zool88/KINtk3iaH7jZmKSkvGQ6u/83LFetlTdrZU/FAOmzbn3OVf/ol3rJn73to=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?JRN2R5bH+EaLpCeZ9ARMTVmTLJyukfzCRvkTMuWDK4h1LBvDtlvrPMaNiRYm?=
 =?us-ascii?Q?XrgtVflYW66bsZ2HL8wZGDwe2M0nmuyZNhjlED1RVLh7GFSHV9GEUI+i2chV?=
 =?us-ascii?Q?yuIlZC5Yv8VnBWn7ftPoYInf7A5aArY+9ZsdW4uA80LQbXuHWyT3avg75M+f?=
 =?us-ascii?Q?1+yYlNbBCo4Dw07pdgeto1Rbe6wymUAKmYtu+P6V8o3P+m7ECu6MLvN+ya09?=
 =?us-ascii?Q?av+r9KTNhX2hQezlj+myXaVYXgW7iBv+ZzdLWneCVKxBwQX3csgcD24TWADo?=
 =?us-ascii?Q?BbuPINEHXZWaYCK3jTtLmpe0Fnvdi7YOGA79VRC893OvIl1UhbWFZXrmflyl?=
 =?us-ascii?Q?UmRFbGmGfzwtDwkn0A8v9wC77jHjyedgaWqoS0g4XDQu6y3J4/kZk0xXFgEF?=
 =?us-ascii?Q?PEbHn1NTCtkWji585gqB5DKpAxUenddaJIbLYUnmGtdfBF28V71n3lzToo5v?=
 =?us-ascii?Q?6OTdPsDNXryuJ0pcJ8Mpy+q+lI3ZNgQSSd2sJ/2joc/Zrgne5r2Qny/VXMvQ?=
 =?us-ascii?Q?C1ZH1qTXnABxiY8XQ90Wryfsj7YFC6lgCTo2Ce0PUO8/CtA5KYlGzRCD9ZN7?=
 =?us-ascii?Q?cO1hr1WBD3OI4Sp1upJZuk7KHXJpwLhxT8Al0db+pa5R+RPNUikleTsAOSR0?=
 =?us-ascii?Q?BXIyp82mE+rkNJKl1qi1o0puR6JuHAMFRFh3Oz/GnUOGprKqTBRz/pM6YY+2?=
 =?us-ascii?Q?hEQPdpVywyw2R9q1xRrprBOc26fQF5XZHGFrRpZgmTwil4EELYQEw+/jHxT+?=
 =?us-ascii?Q?h/WvaIdp4/qWeBI4nyAP6/UM2CnLeIxioJ6wp1r5MTr2feQgrECxb7UOICuZ?=
 =?us-ascii?Q?kJ+zF+xaOO9fJTRi9JkqV+GW8U2ktpCR9dB1WtYgpnlbLVZf6OtaLKaYL7p/?=
 =?us-ascii?Q?S/qvei5LuuW05sRP4nfWAiiLN//7dENkiHhTbuxzAnpulMnWCKxQK0eUH/m7?=
 =?us-ascii?Q?wxN7rts05S7juEB9RNQNUoR1bRxYWn+KIcy/Z9w0K+v+MhTOpN1a4Nk2wVlg?=
 =?us-ascii?Q?ZEULSU4Jutxqg3IXkYAstxnSzQ+LuCAn92X1Lax8/a+34XWD+a8KhMx3lkWW?=
 =?us-ascii?Q?lpiaU3eEWMhpszu5yr6meWTfYx0/+teENYqs7s9FCKLTS00i1zGrdxVQHlmW?=
 =?us-ascii?Q?xkrs8+ESDZkS+wDEqe1wM9a//LX/PpSc1dcHFQN09TD/Uq0s8KuLR2MAyDr3?=
 =?us-ascii?Q?URtzUaK+ITTAWVl9kC5gZKkhoeJHbnUWmuNcNfpbrvbUXMJ+T+DDCWoz2fHI?=
 =?us-ascii?Q?FNY2San29yoUmSNmBjGO9jqazeoeDUvj/Q812b2nAs7+49YR8BkgYKF1D6XY?=
 =?us-ascii?Q?A9NyfxocR0f29p2CL/klbesFtER7KINtxlO+qanwBuW4wZm9NRmogDmtbgTl?=
 =?us-ascii?Q?vwNW97k3uSgh7WE1eEJYzNlk4lJ9NRRdv+jIjAn47IW0h53TWytOizpWC6PC?=
 =?us-ascii?Q?/SY7XYF2R4qAltm6mYQmWyXNUM6mTNZFEA32pyrpSLO+OHSUcK+Zhb19c7ll?=
 =?us-ascii?Q?kGWIwqFfpe1vKc9d/Rj+6KE+4091BL6i/EejbL8MdRq5hBVvUdZZHjWYD/x0?=
 =?us-ascii?Q?8fz0CLgrsR56KMGmsUAwKDKjNJsFXYar0Uw1hQGaY2tMnv7mgHqsvu+l0813?=
 =?us-ascii?Q?AiytqjhxvUYrVg70LDQOu1+RU4+yGXvToMCEvJwydNGeKoJ/Cp6l7fjNdKKN?=
 =?us-ascii?Q?2VAYtGlVbX54MD5MCZ7NRSxbd0VdqsNkYJRB248PGMfM2otCzC9KRO/RVdI4?=
 =?us-ascii?Q?c4asGRgCMA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: LQj5mzw9mXYJiLnudN/paNcLqD+ixH6nnS4ae+E6vI2oaKZIvMdmeG8/XTSIYSgr7oXLfGuqyahoWIz5Yv5utuI23Mvr4j3x7oDvkZo5Yz1gU2ITgt+RKdtIEYCutzSmH4ODCL31NMZj7B5Rfjr1xTGFUXDjDQnRe5VJPJlVbChuwR1fGdnm8z+7aToq2Za/LMEHwpfxafbuQKJFGiJ9CHd+C8347RHPN0jdF15iiH5kk6QIHbXqT2gLwi/3Gaotr93DNhTrtM6dEj89ehWDnGdftNaIPsUuI7pfYiyDi6jUE4riJS0ftB5Ln2pimtyIVdX77MfRP01iImTIsBq8PA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38adbd35-d224-470c-717f-08df5f458ccc
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:34:02.8864 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ztEiyTudXssjyQyHc9e9HSaBDZhksyuRWge1EqTKgHCgi7T0x9QF/ksVYt1FQk8Pg4C3S6aVIRd3SbNv1H1YhPLZA4Ymd9xOOr7I/xbKNKw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9496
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



-----Original Message-----
From: James Widner <jameswidner2@gmail.com>=20
Sent: Monday, December 21, 2026 4:09 AM

>When the hardware reports that a sideband Flow Director filter could not
>be added because the table is full, i40e_fdir_check_and_reenable()
>removes the filter with i40e_delete_invalid_filter(), which also drops
>the per flow type counter. For SCTP_V6_FLOW that function decrements
>fd_udp6_filter_cnt instead of fd_sctp6_filter_cnt.
>
>The SCTPv6 count is then one too high and the UDPv6 count one too low
>(zero wraps to 65535) until the driver next replays its filter list, for
>example after a reset or a Flow Director table flush. Both counts gate
>input set changes in i40e_check_fdir_input_set(): a stale non-zero count
>can make a later sctp6 or udp6 rule that needs a different input set
>fail with -EOPNOTSUPP, and a UDPv6 count that fell to zero can let a new
>udp6 rule change the input set an installed udp6 rule depends on.
>
>Decrement the SCTPv6 counter.
>
>Tested on net with a KUnit run in a QEMU guest that passes a table-full
>status for an sctp6 filter to the driver's Rx handler and then runs
>i40e_fdir_check_and_reenable(): without this patch the SCTPv6 count
>stays at 1 and the UDPv6 count wraps to 65535, with it both are 0. Not
>tested on hardware.
>
>This finding was researched and validated with substantial assistance
>from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
>Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
>and take responsibility for it.
>
>Fixes: efca91e89b67 ("i40e: Add flow director support for IPv6")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>The -EOPNOTSUPP return of i40e_check_fdir_input_set() was read in the
>code, not run.
>
>The test code and the logs are available on request.
>
> drivers/net/ethernet/intel/i40e/i40e_main.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/eth=
ernet/intel/i40e/i40e_main.c
>index 809ba504b..fc7db969c 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
>@@ -9686,7 +9686,7 @@ static void i40e_delete_invalid_filter(struct i40e_p=
f *pf,
> 		pf->fd_udp6_filter_cnt--;
> 		break;
> 	case SCTP_V6_FLOW:
>-		pf->fd_udp6_filter_cnt--;
>+		pf->fd_sctp6_filter_cnt--;
> 		break;
> 	case IP_USER_FLOW:
> 		switch (filter->ipl4_proto) {
>--=20
>2.43.0

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>


