Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F599606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 10:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VV/K2H6K;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kq8t1PIM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D63560AC8;
	Wed, 23 Dec 2026 10:59:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id itwH7bTAhqwO; Wed, 23 Dec 2026 10:59:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87C1C606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798023585;
	b=BoipXwF1Wf9jIFCY9DNZ7ehKtvU6VaJlPLqEYxQGMRDUd6ADKmSz482WH4DGPig3mrOw
	 GIeIcJYr1ZOLySA/ieEML45bHspShkMZdZ+gNJY5WhHlobBSlo8CZn3F1mcFAXTX95fxx
	 YMjNZsEWGVluVXmXFv8lIOZbxDT1jg2jRLPwLggIy21xcq39fccb2yKNL0zlhs+WQqkHO
	 NmisUbDvR4FthrpJXPTubCDdZ+mKBUEHgSR+UY34f5Xac1WC3boKcowJs4iRC5Z/1ptuf
	 c+VW8uzRIlsY9+t8eoOleaNLEq6m6n6bPquOSpQROSShApFQrpUyMHBtt9EZzM23j7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798023585;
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
	bh=nxgDjLTU+eWHT8jUgfpdX4sYSad/YZC/T67cuQiVl9s=;
	b=gy/ZGtKd+J5koVl7lxfNL/9ebo1JObgrlg4ZTrzZRwylvKqN0XYVob+AlP6HCC6s9vBa
	 eb2vHr0wfpCYJwZrp0t611oEmh/MT/xmWpsiK67+ZZs6a0u2SWt1+46/fWkAK1Pjs8TkJ
	 YmPFvGZ6YEecMF4SxfkY7C+ubZsMGVXp7YiDhMvLpMNtDHt0F+P0JzVJV7BXN+TcvgN2k
	 CLrpREDyNDsAt+XErTdrR1tMYYinIh4r/iMwZ3D902DkPAsKSQAVF/VJ6ag2JQrTW/qPk
	 km2KGC9iaBUAKeA5/2opzXTtuOdzvIDpmDWxb4Es3ChcaWWaatvwC97Yk0nena0ntog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798023585;
	bh=nxgDjLTU+eWHT8jUgfpdX4sYSad/YZC/T67cuQiVl9s=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VV/K2H6Kh0GeaurGE+lFAA8ZjnuCowSUfm05ph8T2DlZVPB0cbWz4jcYO3IZ6tdvy
	 +6RN5uWsrLcwRO3nKjmENJyXtXlJNpFNTw5zZS9dswIU0qBl3X7/kGXtRTT87TtkZd
	 aJiZxitA0rVr2PEnnlioPNr52bGskefUSFKkYKMTCJQX3IDsWkZO4tsnKD/Z647TLU
	 lKa2SzmF/EqV4qsZxvzeOOeGAGWXJea1YGWMBQUn+Zh5/y1J/3WEru/WQkH9/psSQr
	 kDAaVdxvxQzJC8takdpXm2Y+H5+L5+uQzBtcN8ft6gd1/yL8dJrC/T4NCuR77Scm8W
	 EHnw1OE+sjH0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87C1C606A8;
	Wed, 23 Dec 2026 10:59:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1ACD6352
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 10:59:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 00AA140AA6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 10:59:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nyh2qERTXxys for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 10:59:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EF41408B4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Kq8t1PIM
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2EF41408B4
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 10:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798023582; x=1829559582;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nxgDjLTU+eWHT8jUgfpdX4sYSad/YZC/T67cuQiVl9s=;
 b=Kq8t1PIM2zctzxTlTV/Nc02RQf7sCuNaROxae4cMkCAQ7yYWGd3O+Fo+
 ATLEapF83OtnXJjPbz5WqzoKhuiZ9Dkq8X3uvSZJzfkFupjdoA5/3H1Kc
 5vfg/vndNz7VCZzxeZ2C+lMEZJw5h7AaoygMOI8juI1O60cxWVE8NZiUD
 FGKU+Ab9Q0nLfwnVYOYv+8YkdmZ5ATLYj/F09YnC9w9CBhNxRjmUtBTny
 7ligM79ubay5Lwq8XaZSzrlkjGjPT+i5hqn2EA/LwLRag9Lmohb5FocZP
 9aEymtDUkcBRtFHkXxqCA1qwF9VWJWX+BeXybMwv2CgldEwmq5kpDriGg A==;
X-CSE-ConnectionGUID: Ooj38nzQTOuJiXwLc0Y/HQ==
X-CSE-MsgGUID: AdJwfGbGTK2k9WknLtJ/MA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7075646"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7075646"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:59:40 -0800
X-CSE-ConnectionGUID: Fg4fuhlESYy5CeDB+RbIoQ==
X-CSE-MsgGUID: iiXnbdPiTNa46uzCI4o30w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19968619"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:59:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:59:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 02:59:39 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.26) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:59:39 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DM3PR11MB8733.namprd11.prod.outlook.com (2603:10b6:0:40::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Wed, 23 Dec 2026 10:59:35 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Wed, 23 Dec 2026
 10:59:34 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Alex Guo <alexguo1023@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ixgbe: release PCI resources when devlink
 allocation fails in probe
Thread-Topic: [PATCH iwl-net] ixgbe: release PCI resources when devlink
 allocation fails in probe
Thread-Index: AQHdkrMBlHpIjkz2FEyAWrf06LHb2LdqcQmA
Date: Wed, 23 Dec 2026 10:59:34 +0000
Message-ID: <PH0PR11MB59025F6040B04BAC7553035EF027A@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <179801251857.3138179.5550762032080124813@gmail.com>
In-Reply-To: <179801251857.3138179.5550762032080124813@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DM3PR11MB8733:EE_
x-ms-office365-filtering-correlation-id: ff67a5e0-d055-4595-6ff5-08df60e3d473
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|10067099003|261028144727099003|261022105027099003|261026140227099003|921020|11063799006|38070700021|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: rBZLt8Np0Pa02ouVaLqBaEUl8dSAljFkzRvoF33SWORkb0wXABgpiXIdPmmckbit8OHAwW45KoYn1YORBII2Jcx9kv6V940p1I2+akqT1v8VCWK11JC1W3oQkhhvOjHMC4/mIUMDWdsKdwMETP8u8zlhHRlMe2Z29Rz06igu6MO9wnCch9GKbGiQ2zmr0Aihb+yWbuesKvcLW6/IZBjpBPfJ738dTTMUcychNAZSldhRMjs1a+izzB3ciIQL/k6fzr20YycSEK5PlLkFdoKgvPQZl+xfpirdIGi58Nx9EZ3U19mBPWMALjnVNG5gjQ+Sz2960UGnCuMkaBI6toxlLWXW/1ciagBpcNkCIuLM6li3x7FCb1z+LT+PU3fAmB1P8pVZdWYIhRXVwTnOl6+co3zQLh+gvB2L6Vc5GQv+MA1VO1Rsfr3BnkPUzG9f+tFtQUms/Y9mHxX5jyxd/aTgy8stsktih+ltkvAr3yO8d/u/KU3TCL1qDqKOdNJmI/OyYm81b6pItoB47xv1SVdCChBabv25mtuIfYlHykm2YjiK8u8HiQ9ethyzW4X9qHomPfsgfL6RjEuc+A7RpeSlFILHwtc03jFd/tqFxTg++QsY5pkOr+PaeOk30Bx7kTJcLNQUDQ6ddksTXzzAhRXYZjWQH6W0X6aswrcJxeFKlw+gjZ1gJYyECMXTRb8VyAG0l+OkxFMmmA2/lphwhjYQYQYlT+/3y/Ljhuv0zQ51BvqvgrXJ082L/DiNj85iItY/
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(921020)(11063799006)(38070700021)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PXOzQvMPvAOLIPsqLb0CNWgP24mBkOiVj3fWnuIo/OwNeDqqiCbFwHuOA+pq?=
 =?us-ascii?Q?u7MNysrVI3qBsmtPDgrW77utss/i60wjw+W0JK+X30KhR1lJt7/WKuGZgfgT?=
 =?us-ascii?Q?83J7UejL/ATd2AMJqq+TIHDX2XCqzgmXPp3hed1EKN12MT1YO6heZI6uZ366?=
 =?us-ascii?Q?h+2A+MHUq5ooiSTqylGd/6RJ8pcwbTNGUjPLHMHriqfBXUBvRXkTwYt09qKq?=
 =?us-ascii?Q?LIRfz+q2iKpfA4qoZhOEDYjyS59Meog7GHTGO2H95nGM1KWDm2yge7mFgJkh?=
 =?us-ascii?Q?i/Zsed81cYobhrRn8h0G5yf/GPfk2AAvGZyDmuM3INdr2DimW6zkwUIwRwiC?=
 =?us-ascii?Q?B7cXa7LUn1vDojbQNU5N+nhk+ZhGqD/cXIvT7CDhRrKURjuo6UqOd4ujYVfG?=
 =?us-ascii?Q?4FjOWlvX0DBNolxn7LUpROYPV21Se4nEdStElKb/Nn2GpCqGRv2ollEhccF+?=
 =?us-ascii?Q?ueSADL0I84C/JD6wcvZbOHyJc77HtdQWLRe2E2RH3KbfdOYa7RK8igiDxXWQ?=
 =?us-ascii?Q?ZArcGnsCgqQgr4huHwuBX/N9VCPjBZcp34U/OH8WYOjMx3iYqAtmZ+J8+xXy?=
 =?us-ascii?Q?9xDkkp5kR+oqzSx9KM5Y4paN2OPikQ9hF9Hipq7vF3GtPppLGes8V4x6lHfH?=
 =?us-ascii?Q?74InC6G7uU+0HCIq/j1seQ8BZvbfUd4tKWmKIGvM4VZ1s1c7bZs0eLcLS3ra?=
 =?us-ascii?Q?Oxv40vqSJgrQLwqx5i3LBowvphzATqJMXUxsK7cA/SMEdRIY7ctP/Y14Y4SD?=
 =?us-ascii?Q?BvaasXaNukW8sRHUWPSCWOn/Pl+12JnBdZsvF8T0WqNV0E3HnwikgzT5GzNL?=
 =?us-ascii?Q?yUivIHoNyGkAlPtZOo8Lj0IwazO57QrYIt5CU+LA3jaHE1lOV46Rf/HxuH2f?=
 =?us-ascii?Q?RqP/rbkWZVioRXDz2iFzIOnBTe0pVFkE94k2qZmvE5cGc7yYsbulcHx/Xry4?=
 =?us-ascii?Q?kIOh55G2R3xmHt93PzIgueblwIoeAO93cJaRTbx9VD3L7Io8FDliBAI8y24I?=
 =?us-ascii?Q?uQtZvGs9NUGJbsF9a6E0tCjkGzbM+XCl6paHyPSDnStk63c8QUeCi3gSeLlc?=
 =?us-ascii?Q?mNEtChAGQx+q0M2xlx2xrRz0FcgFOTgxuc+w8qXJvNaRDCkSwdvuYmXTS3Z4?=
 =?us-ascii?Q?6cv4kRhsC5FsF9UbUFhmnM2VKDbXlDzFjeOAi2idawpT0P3sEiIhRVPulTAG?=
 =?us-ascii?Q?J+Ah8sothab7wSb6v46SG2+RXdt4U/75TAFedxsgGpELXE6JkCXjGx28x281?=
 =?us-ascii?Q?BQuVCQVLMM/JFLCM0ktdWxKlso16FpRgdyiY63yOiD4T3/WKK4+6PQPAg+ns?=
 =?us-ascii?Q?6oo1g1sLtOQcjlP1U50Z6pQKtui3IHDI6AJ+sYGI0njLAyMmhQ2NpKdVDkKp?=
 =?us-ascii?Q?2DnCyixwSyrMnEkh/xNjYBiNwmdole40+v3K8HE02TXKRWxxSKYc9iN3DUUk?=
 =?us-ascii?Q?29DH0T1/NmDLZrpusWY8HxGdZJaVxwQXSkM2/IpRlVasd4jaOC9cwBY5zIuO?=
 =?us-ascii?Q?OMt/Gwo7lYNKYEdUxJ7jbf99HxBZRn6d9IOXvZgrwkNsD3DVm09jp3tk1Hwj?=
 =?us-ascii?Q?C1gWHOAZv6Brfv9QP3wBh0hOIMBoYKEj0wYgEOgTCDWSPW2JExyak4WcdlG5?=
 =?us-ascii?Q?3LUXj9ydrIZsmmEg3Z3sCx/3l0nvXkp8upCbMW02e5LOVuZGGSX5//0Jiirv?=
 =?us-ascii?Q?w4qfP9HLAz25OSw6XgXCeGsoBDC9H3mIH0H7Pu4ZoVwOPKpX2FjGkcqUijhk?=
 =?us-ascii?Q?fKecgTHWRw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: U7kGXntJOSaNgwwlTKAmt1jMadvcE0p1XLwd/+Mcm3dilt36vWj6GgogmIdvkspbmzR005XFbV7zO255vzayYwtNgMwwQXYXrr3Zd+2b2nGvjcaqXdBpKaXRS6NVGfYg1CpoxG1T9zeM5co6hD1iQTMn32Kc2dPedm33r9HDol4Iq3fNaYWWBeUckO55rVOEN9+On4gRNp9bDCUmragT/uMLw79IkKm2/jCMw06nuwzS0DQpaZWPyuqFMScHIBTGPkqAAcY3SV1DNnP31jDCO53noUJEO5WTz85ouiwJWRNDg49RpFVreHfgPgle9sp00MFDHABNthHeaICynGao0A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff67a5e0-d055-4595-6ff5-08df60e3d473
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:59:34.7389 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X6qhL4j5gmTexrOL+P2/O+bUoBkpRnYBKilO1o08N/J+0S/ZPwaeCXlJKUnF9ml12zdozcYxsMa/Hz5bX1+uCQu/XWnuOVOu7erGxRJWijY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR11MB8733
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Guo <alexguo1023@gmail.com>=20
Sent: Wednesday, December 23, 2026 8:55 AM

>If ixgbe_allocate_devlink() fails in ixgbe_probe(), the device has already
>been enabled with pci_enable_device_mem() and its regions requested with
>pci_request_mem_regions(). The error path jumps to err_devlink, which sits
>below pci_release_mem_regions() in the unwind ladder, so the regions stay
>claimed. In addition, 'adapter' holds an ERR_PTR at this point, so the 'if
>(!adapter || disable_dev)' check before pci_disable_device() is false and
>the device stays enabled.
>
>A later probe or rebind of the same device then fails in
>pci_request_mem_regions() with -EBUSY.
>
>Clear 'adapter' on the failure and move the err_devlink label above
>pci_release_mem_regions(), so that both the regions are released and the
>device is disabled. The err_pci_reg and err_dma paths still land below it,
>as before.
>
>Fixes: a0285236ab93 ("ixgbe: add initial devlink support")
>Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Hi Alex,

thanks for finding and addressing that!

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
