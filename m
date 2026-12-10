Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E58606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9WZ0+p0Z;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ARWetrOz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D82C3813C5;
	Thu, 10 Dec 2026 11:20:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qHHSV2wQ7yoY; Thu, 10 Dec 2026 11:20:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D99E81F84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901640;
	b=qF9aB5zo+8KHGDwKepIf04fZK89aj2tr5Jl6UPpnOcLSpnIB9xKrmDY75HTnc9e4rFbB
	 uJLtCvvKtHeSlQxAf+bC7YC42uA3YkP7VBuAhV0BQhKTgIAAIVRtUCO2Eh+6ONuhkvqw+
	 j41wj6LJsEZ9Sz6sKEYBsy9GzfT6mSx6ERJjx9rUgmN7kqcF7bPNtvJKT2Piqaevz05nt
	 NKTtzYXJNszRd6sfTj0Cy8u6iHpWjX5j2ZBJsaTiaTx7yNQgp589AD9FwoQ13wyw7PSVz
	 +81E6U7NeyNtijYmwUfOiB8eZPTuTUwgKkmd7Ev4M6tze20Otly7AzDYj2iYh8R+pHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901640;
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
	bh=IreBQ1fVlckrpXu0jhDZ/TvS0mzrRbmxwKunmbRzPnU=;
	b=KVL3B5g+tjphaEOOaj1DrXU56T24QIq7Gr3IzrBJkuquYmwQ96AHEvjvw6svOwEjwVhI
	 02A31iYE1D0LWPVM7lU0ohsciEgmb8uVIR2oN5a0zREIhdHeem3r+KIWnd1e5GVZ//nM/
	 VS+Dt269+JtqMrna6xFIal0XSVE0sLjXjNFoCZpck+wzinT9/7EdWVHuI7CesxXwxrbpX
	 AiOchC5EoauI4kP2hwHrexwmBQpdqCxWa8so4rMSHczOwOZ706dXA697fpfIoT6t+GuwK
	 Ze+DxeyZ7+PSa8MV6WAh3A3FP6MP5DSDh3VSnWdV8Vh5jyI3QWq7GUNW84rbVF58mOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901640;
	bh=IreBQ1fVlckrpXu0jhDZ/TvS0mzrRbmxwKunmbRzPnU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9WZ0+p0Z0R1r2nddRNWv4BOGaNBrVQZh1aUFOPec26q+rpp7LRzogX4hJMLiJ+W9R
	 EmAzftMmAFLE1JAjOO9ZR3XsqjJyHz5XOJEz1Nj6usE9amFGtDssC5YJ1wWaV7TQMj
	 L4jhZgYUAhtdmo6hC+S7SSf3i+jtZLfwVX1Jt0RWC/VmUWSX+kNK8FDajdJNdu2jqm
	 5jmp2gkQ/g8MzKPAP5LAuqKn+SyY4flWoq6VW1RdBiFy0Va0KOgQUosHG3gKg5pInv
	 XeoHI0m5thGUAhcMCo00hySuMi/muuCruYV+CzsaUDu5enlpHATm2tUdXtU4hIoVBG
	 A6zHXvbhurNwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D99E81F84;
	Thu, 10 Dec 2026 11:20:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E9D6372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4621640607
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yksXV66zZSud for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:20:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 531EF405D0
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=ayush1x.singh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ARWetrOz
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 531EF405D0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901638; x=1828437638;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=IreBQ1fVlckrpXu0jhDZ/TvS0mzrRbmxwKunmbRzPnU=;
 b=ARWetrOz5OZ6e8zhL12maZTAePP1UFiNfPhOj702+oFa/79GlNQDDYFJ
 +E03lQ1Xp7Fe8ctsE/7OdjUK225zNC3uBskRd5qOGqXzZBUvqsjk5FJR0
 etNOumpPJjpZXQzxfuPBjACg/T4XSoWxjhSMvmgvyoT3QAR6XjP9h4hs7
 2elfe2SK1ySlFv1rlMfOdMUCAUYQ+pzsNWP48Rojtxx2Y0dNPruMmVaf+
 fGBiqOm6DJ38Sf3AaJnQQgyY6KDYG+RF36qBMZ5JFEdl6ERB3TFsfbTze
 qVRXG1KD6p/z3LdkwbVysqZ9vLkpWlMKpbE4jr2KWMznNAHXqVKDIGeJH A==;
X-CSE-ConnectionGUID: NvwCKakrR2GDtZuxZPpPOQ==
X-CSE-MsgGUID: aXplI7SmQI6exrzwuv440w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5799379"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5799379"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:20:36 -0800
X-CSE-ConnectionGUID: cXLIy9D7RrCmBV3pum+Eaw==
X-CSE-MsgGUID: 9UrHPqASQUKNMiiS8qZf5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15517140"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:20:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:20:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:20:36 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.31) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:20:35 -0800
Received: from DM6PR11MB3978.namprd11.prod.outlook.com (2603:10b6:5:19a::14)
 by IA1PR11MB6345.namprd11.prod.outlook.com (2603:10b6:208:38b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 11:20:28 +0000
Received: from DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca]) by DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:20:28 +0000
From: "Singh, Ayush1X" <ayush1x.singh@intel.com>
To: "mheib@redhat.com" <mheib@redhat.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "jiri@resnulli.us"
 <jiri@resnulli.us>, "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@google.com" <edumazet@google.com>, "kuba@kernel.org"
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "Nguyen, Anthony
 L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "horms@kernel.org" <horms@kernel.org>
Subject: RE: [PATCH iwl-next v6 1/2] i40e: move ATR sample rate from ring to
 PF level
Thread-Topic: [PATCH iwl-next v6 1/2] i40e: move ATR sample rate from ring to
 PF level
Thread-Index: AQHdWYeCKaPaspHbUkiLiOxTAIOYf7dWfMGA
Date: Thu, 10 Dec 2026 11:20:27 +0000
Message-ID: <DM6PR11MB3978B2D30A7EB629B135923FA5542@DM6PR11MB3978.namprd11.prod.outlook.com>
References: <20261011134952.54887-1-mheib@redhat.com>
 <20261011134952.54887-2-mheib@redhat.com>
In-Reply-To: <20261011134952.54887-2-mheib@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3978:EE_|IA1PR11MB6345:EE_
x-ms-office365-filtering-correlation-id: 5c2169a0-ce7b-47b3-4677-08df56af980c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|4143699003|11063799006|56012099006|6133799003;
x-microsoft-antispam-message-info: BM0cmeDzYfCi+5VxY8qoLAKNxp57VjJTMvX2e89x9Ln6Qfynok9KROu7NuqafTwKEeMr33K3tP3udJHktFj2dnSQLqzVwfbn1aI99uHbWSpwMfUmOoUxikUhqjs1YSXnPi3RMCtYv11W0bNhePdUlCtBnmLw+MDRd8q4lKQsv8oBSjwM4l0hPQDMyBu99rToibFmbd8KQi5ZrIbOis2kAQXjSdqatB9b1aPz/cl9pd6R6vW5C7aR+z22aw8jJPxb6iVfvxIbxrvRUaaaiDxCnaCKmJzjBJYoZSOjxDv1ixtbR8vx73A2xN+wP4lb8bpcglHVJHN8LLRXL/UUsITM6iFXJ4lcqqAIFmL70KSp7O/VyCF0oDe/xTOmYEgTJ7l7ccI6Iu6wJL+GrBfEPCERL48sBziAj5uHBHb5snwvi2WBK0wRSqf+sNiAmUWLc4DAlOwjUBngDAU2FvL5HCBMDDHJpu6tcyFN7WQyu4+86MtlJNzMlfWXW3RdcJwJmi/buL0OiHXIVZmI0rhE6XsdYvp/TJ3kOTq/dRINtBPly//77x7yHL70dq8R8U697TnM/den7mhFv1iiPp7JKjph6cYPquz+kj7hIvMwbsP+Gyw7tfX3tBkxTE7zQEF8h2q7F6cWtlTWePe6mwM5U/L1YkgfrGqkuWzxnaErMambQqTLFi6BoVM2tqA6C+icFg9C4S68V5jIXM9B6QZ8BlDeXGPlJpkKwy5UPNBzH1CVzqI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3978.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?45gdXfPmNmFXsZQdt/iiWxYTY5vL+05gCFFldG/Sz8k147tMJ4twZsJB7WAW?=
 =?us-ascii?Q?aSpCyid2eR2ZOAKModDsNUwHlSGmcYYh/iaL6p4BR2FqoSO/M4ft7sBveYqP?=
 =?us-ascii?Q?4uZxONnSqj69LEoP60FW24UHsYdyEmPIg72z0AeNdy+l/MSzLdkliJwex+tK?=
 =?us-ascii?Q?hDNlsjtXnGdTeY2oWHacKoFAGuw2iIo8SiPqrNeMMFugWbub47y7g2227v+v?=
 =?us-ascii?Q?eiz03mIXUOsUx0nFV7felON9IxbcsS/yVhmCaMN14qKT7DbvcTY7825GGb0U?=
 =?us-ascii?Q?jBmuE8Yk/DhYBzvSxbTes72yXnjB77KeuQXtxN+WdTfIxzfqBoa2ox+iDIqw?=
 =?us-ascii?Q?iCXgnyyt0sTomun8t1NUVcHOUTlkmEhqII/GHTFhW9vbgctAZeVlxmbZEQw5?=
 =?us-ascii?Q?oM3eEqov4f2QuMEfb5ksqv5ihcEe9vdHON8DT6eHucj7MBPEjwl50cdHm4zR?=
 =?us-ascii?Q?hkzg9Ps7qQ+hDb8dbVMJDxpztuamwxy85ZSjsez1o2ce5YqbRwl/SXnsChj1?=
 =?us-ascii?Q?zRHLCrdpBcqGIkYK/A80TdiGfeldu5StWByd/Tv+6fFD6LJ6RipSG+7hWHm+?=
 =?us-ascii?Q?DSnRuexuXkI/+nfPGO+LHMpvbUMrtDkwKUiBd1rmyozcxP4fLyyJ2DYYNtOr?=
 =?us-ascii?Q?NAcKMloqwtxPVLnqntB3VVmo5XuYgPUgXNZ30xtHCVO6p+r2nm6T/d3CeAPn?=
 =?us-ascii?Q?pqeWCWtCPvQKXuxelMfXB4cPFEJ3n+GZYVrnBypb/vkivrOMYcMrNz4QCEz+?=
 =?us-ascii?Q?v7MLoVRqq0KCOzUc+dKjmMmhTNnFG4OaQiItTJgcD4IdMP/TZE5LTex9IqVn?=
 =?us-ascii?Q?pnZzbhzHw8MQNCv87fgeHMgsQPfnPCJPc0lv1fhVZhwJ2hM4yCCXUyg39rix?=
 =?us-ascii?Q?H1wpzKw344f3g3LUZkCfa2qFeFLquMXnKHstHAIKyIH6jF6bMy59J634foqE?=
 =?us-ascii?Q?/L1O9LjexUv0VjufUX6MDEwrMh3MI8uNeEc3wzbr0MTwpDtF1edXoXbeh2RN?=
 =?us-ascii?Q?EvNgbSW6Vx7nA/85Jarh5Y2P3SPVy0F0zGdV3htu6vg46MXfikNRcHI+gASt?=
 =?us-ascii?Q?sDvIIv2Mb85RB5EeoGtXzyR2pqigsQFoFk5ekV+UoqFtOcYZOGVioZZ6D1xa?=
 =?us-ascii?Q?yaJbzk1V3m4OqqQC3h2RgQdYlPAcpFv4VJSEfBc++pGDT4XDbPcIOiJyB/Xe?=
 =?us-ascii?Q?RNe+lxld9yfMq5sBGZpTfYRSnwcGRy67Zkqsl3pc6xAZS0qU0WnVX3dtOzSK?=
 =?us-ascii?Q?lattmbnz4mKbdkXaJVPuNbS0bVSttRVioN7+Wzc7ca3BEJm7S5XwBkUAQsCo?=
 =?us-ascii?Q?z5+xBh6HxF5SUXqWKG//BLg6gxceHTuBHy+sWLsRI6mYZullA6V1TeZhwziC?=
 =?us-ascii?Q?6FXPPCBxJGTknArom8cwAol0mh0EwgC3dzueAGerRgrPvJ+q+XX9HgLmjrsw?=
 =?us-ascii?Q?+TQXxI1MpIp9O51qVOuGmrvEqBtSuynT495VBVVIJy0BNVkdpy3vwgI20B1R?=
 =?us-ascii?Q?szSmq0+J3Mz4tpE4NAYLaqqW8VCF7S0foa7k5PHRTQERp9lR6R6RINX2WrWO?=
 =?us-ascii?Q?RcZUg5pDuWUTR0uERb27VKK/v/JhzMGsCXXBkPzdozfCcMoAyhvHoqQBkxim?=
 =?us-ascii?Q?pirQomLxy655VjPIwv/m/kzeluv0RSIMDRvzVULodWiuNvh1FrpVGCQhP+O0?=
 =?us-ascii?Q?zolJcRcQNWDL901rHFbRr61PVfcGFrM/MscAf7xrVgAQASpjdjIz5zUZZq9b?=
 =?us-ascii?Q?v5LmE41xgg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PuHCFMIZIIWQa8xsTwiXJTMYD55PyzJgdSwA3OmUiMWemKzObl1D2IPzqJYRfOGJTVnAde1lqwcByAjuYSWuZpGLjnNm9klwraRlspergrpevQhOLgV3LjYwNS/OUnu411g4V1KGJ+sWpRfyCN69JCsEz0xWu6Npc+pvQ0FNnbNne/qmw/dT3jqsq8G0uMR2YO9DL/w5ogdXbWC1WMin1N86s7tmEMdx4p0BcrTjpwdDCcVfon1h0Q8bPGnSkHbX7Ja0oQAgUtmN+uq8KsLPF/3vY+8t4V9H84LelrGteG4AwOlxAXP3CW9R2ZVuKZDRnf4KFBD2+V5uEe1nzVbO7Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3978.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c2169a0-ce7b-47b3-4677-08df56af980c
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:20:27.9629 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3jyO8VVWQjriVStfp1DcI+iPIyTJhHMugZHNfEQ2l1e42x0qnCKftYBKZ3U1kReU6JN7+MmOka3UXfiPMWyWsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6345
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> -----Original Message-----
> From: mheib@redhat.com <mheib@redhat.com>=20
> Sent: 11 October 2026 19:20
> To: intel-wired-lan@lists.osuosl.org
> Cc: netdev@vger.kernel.org; jiri@resnulli.us; davem@davemloft.net; edumaz=
et@google.com; kuba@kernel.org; pabeni@redhat.com; Nguyen, Anthony L <antho=
ny.l.nguyen@intel.com>; Kitszel, Przemyslaw <przemyslaw.kitszel@intel.com>;=
 andrew+netdev@lunn.ch; horms@kernel.org; Mohammad Heib <mheib@redhat.com>
> Subject: [PATCH iwl-next v6 1/2] i40e: move ATR sample rate from ring to =
PF level
>
> From: Mohammad Heib <mheib@redhat.com>
>
> The ATR sample rate is currently stored per-ring and initialized when eac=
h TX ring is configured. Since the sample rate is a global policy that appl=
ies uniformly across all rings, it makes more sense to store it at the PF l=
evel.
>=20
> Move atr_sample_rate from struct i40e_ring to struct i40e_pf and initiali=
ze it once during i40e_sw_init(). Update i40e_atr() to reference the PF-lev=
el field. Change atr_count from u8 to u32 to match the sample rate type.
>
> This also changes a user-visible behavior: previously, re-enabling ATR vi=
a "ethtool --set-priv-flags ethX flow-director-atr on" did not resume sampl=
ing until an ifdown/ifup or PF reset, because the per-ring sample rate was =
latched at ring configuration time. With the PF-level rate always initializ=
ed, the flag takes effect immediately.
>
> Trigger a PF reset when re-enabling ATR so that fd_ena is re-evaluated in=
 the TX queue HW context.
>
> Signed-off-by: Mohammad Heib <mheib@redhat.com>
> ---
> drivers/net/ethernet/intel/i40e/i40e.h         |  1 +
> drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 12 +++++++++++-
> drivers/net/ethernet/intel/i40e/i40e_main.c    |  9 +++------
> drivers/net/ethernet/intel/i40e/i40e_txrx.c    |  6 ++++--
> drivers/net/ethernet/intel/i40e/i40e_txrx.h    |  3 +--
> 5 files changed, 20 insertions(+), 11 deletions(-)

Tested-by: Singh, Ayush1X < ayush1x.singh@intel.com > (A Contingent worker =
at Intel)
