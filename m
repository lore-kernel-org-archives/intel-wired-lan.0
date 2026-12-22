Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B18D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 18:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=S/Ci/xYc;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nmq8IbJ3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08B9060816;
	Tue, 22 Dec 2026 18:07:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aq9rrl6JweA1; Tue, 22 Dec 2026 18:07:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FBBF6087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962868;
	b=nbxhgHMR/6TJsnSJya634PgA20D78Sn3vMOt6d8ih51LeumQffYBq3ggrJzhOHEYfR1g
	 wxKkfvtX1qGoY5kATkkT5UAOup3Pwr1lofTez0kpn42PolifMQqoMSB56bK0/3VuimB/h
	 dSYwDfiZftqEOKRUYcWvue2vJxT6n9YHItIoyEz3+68PPqwBCA3uxTMbbQYvKKAIzcWXP
	 dtNu1chaZLaU4cMFxAJ2XN0fDvXNocOH2HMAJStTtk3BEiCRcGMedSXfHamtzylVb65Wf
	 mr3g1elm4HD1BWzJaR7SoSB/mMpwejYJ8TSDdrRgOouA13rrcdrXoJDtlQtrsP0KEew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+GR+rufJEmV3UZTbfeaIkGdog4cBA4jg8ngVLW3+aoQ=;
	b=CpdjhYAXneToqvCm35LonECsMqvsOKz5Dx9Gbv5P9SfqrLAgU5GLL3HMKEx8bnTSCXMf
	 ACKGdxGCS3No7dDktmH8sr+bO1D+oeGDPLgiAEQhq3OC8w6eBz7dRptJ9r5aJ7tMTyUFn
	 4lop6ji0yi6Zp+gm8VLLXS6lNnUShi2YnIhjo8pe21Vah0cGZiTAHUck/0wyz/emM+u8e
	 yzOPQVL8DOvETSpYqSiVNto8Ha9gvl6XEGGuPhqvxL9M3u5RO+e6FbVq7OJTeELkkpo/3
	 IiU1pIZJl2l6UIZhz8TxI1N0Iwj0i3yT0JGnpC8+ZLpZuQCrVTJIWwFsYSn+nUGJ2iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797962868;
	bh=+GR+rufJEmV3UZTbfeaIkGdog4cBA4jg8ngVLW3+aoQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S/Ci/xYcp8TmAskmXGqlQrd2Ae2ndQrta+A52elLhJONDvW42kzaIaC+1GzCnTgtn
	 MxxpLXLHbOoyQc4LWXfDy2HZgwQdr6Q1lZwK9xZ3ZIDxnpvK9uz5Gb03eotaw0aq3H
	 1f8JFv3hN914y9WcWXfSePQB9bDW3CZYa4sW4foytvoyu5PG/GM7Mw3wGRHdHIZb79
	 G7el2cAwQ4GHV6idO9QSdCr0tyGJZVIW1i+vBArJiKsHHqjy5wysJL2cq6l2LcfWyP
	 tO2ZlIY17pOtLzGBu5E0V4CBI68Q3auxLHEn4JyyO3NpQiOtP2bYn/rkjoZ+J8RerJ
	 6wKsaGWuRJXtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FBBF6087B;
	Tue, 22 Dec 2026 18:07:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 259EA1A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:07:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 16ED140667
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:07:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i1R8Nel0r8KK for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 18:07:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05CA340663
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=nmq8IbJ3
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05CA340663
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962867; x=1829498867;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+GR+rufJEmV3UZTbfeaIkGdog4cBA4jg8ngVLW3+aoQ=;
 b=nmq8IbJ3KqR12tr6T1ZoOlBnKvpzsmFRq4uwgw4r5JRkwEZ20xZuGxI0
 STt0hK2rGJ3JT7rEMYfzZn5otJK0u4SDtIdwOEoyD1CS16nD7un9eANqj
 nhZ1qeTcKjJraIgM1DbdzHPo9hMlBh4XDsNq2Bv3a/cFZZWwhie8bU3Eg
 Rr4R99nTE2wT8pmlj1PTnEHtHJrUKkpB7upkChMXVD+9aa+g8+45bfw5C
 s29T68nxdvqUetdkyaEddQ6SoLI8zi++g4oyYFeD2JgoqrsbcQph6WrBw
 WNYGcKsNa5bXXL0H2jeAaZXOLe/bl/O7dWcez7vQk+r/QLUJ3J+qb/9HA Q==;
X-CSE-ConnectionGUID: xtItX7pgTbuKWyyIz1M+Qw==
X-CSE-MsgGUID: GQgRaB7rS4+nX5kVYmg5kA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6966913"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6966913"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:07:45 -0800
X-CSE-ConnectionGUID: r3oDiwefQVyq98FKXJuLww==
X-CSE-MsgGUID: EUtnd0HoS8ihx5r5BHAGEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19268986"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:07:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:07:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 10:07:44 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.9) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:07:44 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3SPRMB0044.namprd11.prod.outlook.com (2603:10b6:208:57b::20)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 18:07:40 +0000
Received: from IA3SPRMB0044.namprd11.prod.outlook.com
 ([fe80::346a:b587:2920:6b1a]) by IA3SPRMB0044.namprd11.prod.outlook.com
 ([fe80::346a:b587:2920:6b1a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 18:07:40 +0000
Message-ID: <b9a22dc4-2b8b-4778-bf30-e5f1045b3841@intel.com>
Date: Tue, 22 Dec 2026 10:07:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
To: Ivan Fedyunin <ivan.fedyunin@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 <intel-wired-lan@lists.osuosl.org>
CC: Dima Ruinskiy <dima.ruinskiy@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
References: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0338.namprd03.prod.outlook.com
 (2603:10b6:303:dc::13) To IA3SPRMB0044.namprd11.prod.outlook.com
 (2603:10b6:208:57b::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPRMB0044:EE_|CO1PR11MB4867:EE_
X-MS-Office365-Filtering-Correlation-Id: ad371711-2143-460d-a907-08df605677a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|11063799006|56012099006|5023799004|18002099003|22082099003|6133799003|10067099003|261021123027099003|261009223027099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261021135927099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: UwTyL4Nm4Ke91kLI0eiTSeh2lD2knbZ34dvbgyTMlFo67MCdhH2nz4SwJMTrcqHmzkqtjSAdJIf1d2np2ggciZs3OoyOexdMdQJztRTdnltxeGuSP3hfKZy368PBt4CwN0IUE3SgmZQYhpLx9yPXlRAuI0A5FhMLQkdYJiy8YxKJgM8Wwqra2b11dX/LykaPHTgRsSnNJZTooNQLMfkb0POQw0TaFb9xHTVWZAgnntEE4S6d/Lzyz1z2Zkgk+f4Dr6BfhXq9GhXcvFqwZPTzXnPnjvRfKM8dzTOiUkCIAw19w8Vp0nlOSvvz330QRWhiPNdl0E3kEUQM6ZOVIEUQQFLlFo9td5DePY2/ItdKh0oXefmIGnf0/FLlQbYkX0zjsQNGn9X9RGLOBHj1B5PsukEg9GdunVKe955Cs10TI3Xe+OASLhVP3SKWPO44Y5bPKvR79Lud1bIDRWySPH7ispFQwasO/bKqFMdZh54RN663ZSO5RBnaJ5fW1UOJS2sqSvX3Ibmri7v2Es6cIaCtIyixocUraVHFEPHqwOp4OPFJWN8A/JJSU7ZTl4LrKoF7f8FFME0NC/2J6rKFpX9gB59liFb/NAvbN2uEA8cDO8Cbe9IUztD7y1uqhhv7WpHUTxOkyT9xYVl587MmKfT1LnhtjZ2xj4VOeBEGtBl47m8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3SPRMB0044.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(56012099006)(5023799004)(18002099003)(22082099003)(6133799003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021135927099003)(261026121527099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHB6aDgrTjRuUU5rdGhzY1N5dWowQTZsQjVUSmkvUmZDMzcyU1lVa1AvTld6?=
 =?utf-8?B?bjhMTjJUbERHS1VNeDNhMkg5QTlnRTk5VzRUQ1h5N09oallYU3k2RjlVSmxh?=
 =?utf-8?B?Z2ZzRllWcUhhekZMRUNyM0pVU25abVpPQ1FpeTNQMS9SYnRHU09KVWFZR2wy?=
 =?utf-8?B?Nm1obThqUHZZWlVFKzhRTUZZaFpCcWo0SGNJV3VqVHg5VldNTFVqbUJhL2ZR?=
 =?utf-8?B?eXFQb3Q0Q29Ebmc3REtaY3IyNHlaZjlnV1RZMXdta0lkYm9weE9yd2lZdDZE?=
 =?utf-8?B?b0lkS2ZhREhlbUNOS2Y0MHVuQkZ2T1JCdUVIN0dFQVJLSUlNU0E0WmZZYitt?=
 =?utf-8?B?SFdLYXVzNmU0dlgxUkV1eld5QmdCdExRRGdvcmdsOGdJVTNzd2JwQ2lVblhD?=
 =?utf-8?B?Wm9JYnpnYjBTV2QrR3NrV0JsSHgwNUhENFM1WXp3NGRYRENuSUxLOHFydGNP?=
 =?utf-8?B?ZXBWNkJ4N3cwbkNlTzc3REROUjRUNkZwckZFcU5pRTBMbVJXRDlvbHFmNmtM?=
 =?utf-8?B?NUJnU1p2anFURWFob0d1eDFJM2gvNm5ITUQ0Z1djYTRMTlNmckNBVGRBM0cr?=
 =?utf-8?B?Q1lqanBJMUZPcXNLN2drRFExNXBad0xrTDJOOFBGTDA3M3ZSbi9VMWJNVFZI?=
 =?utf-8?B?cWh0SG9aVzVkNUxWMUp3QWFOa0p2WHpTSjZwMWRxcFFJMlJvQ3hGYjFRa2Ex?=
 =?utf-8?B?SVAyQU9JMUlSQWtyUG9iMWM0T0hIam9kaW9IZU8wZmRJUmQvK21GZEx5TmlT?=
 =?utf-8?B?THc3MVRBTXNzbXV6cGgxY1QvcTJCVHlpY0o3azdueGwvZEVlMEFML2NJVXNW?=
 =?utf-8?B?SzNYRzNVZGNjT1d4alJLb2ZEMmFzK3dFZ2Q0Uk9WU2FrK3hqWFJlYlRTV1RX?=
 =?utf-8?B?Ymk3dkJNUjFMMXJGclRYZFlKZ01DTEdMUWhaL2lUYlFHa3NGVXZTM3ppajJZ?=
 =?utf-8?B?eXRGZTVkOVUrVWxvSzBYL3ZsNWZzTStneUtqZkFuY0ZEMDdCZDU3aVJVRXVm?=
 =?utf-8?B?SW9YcEk2RFA3U3lTdVF2VFJ6MHJGODcxNHF0VnAraXpsY3k2aEJ6cWpaelZG?=
 =?utf-8?B?OU5SSy95OEhGTDh4VUgraFpSQjF0R2dSa3NUZ2xKZWZTaU1HUjhoRi9XY2pU?=
 =?utf-8?B?VHZVOFFJRTIxNHlLYnpaR3J0VXZqWmdCcG9YcE9mcmRvdThIcFd3M0VwVEJv?=
 =?utf-8?B?Z0MyclhCN2JPN2ZsMXJWYnNvVzNFRFdKSmpGeDFEaVgzM28rNnh5S1F0NnhY?=
 =?utf-8?B?TTNhdVBKYzluSDhHUUNRSDQ3aCtwNm0vZG12SWl5SldKOUQ5NnFveklDUnZP?=
 =?utf-8?B?OEhBSjhyeU1IU2V4eXFIM1lwTXhwc0ZodVd0YW9FQ0s5QzcyaWpSQnpTSmRT?=
 =?utf-8?B?dDMzdFh5U3pMM2JhSVZMRVhKRXU1eVljbzBKZUhNZFI1WWNJcjkrNWI2WDNJ?=
 =?utf-8?B?aEUvQXJjSk56amVpQlgyMjdNVmdnSm1wZXRpNnRFcmZVUDUyTjVFODA3VktE?=
 =?utf-8?B?UVdFUWxJZWQrNDRRbVFmQ2JGa2lNdnQ3aElCMzQyNmlYUEp1Tk9BNzdKUll0?=
 =?utf-8?B?ejNZQ2dQSlZwbFBIQlVDT1pVVWFOY2JrcXRadm9zQWE4L08rQ0xSZkNLb3lk?=
 =?utf-8?B?THZQZW95SDF2OU9pUUl4Q3lxTEdLTkJlZEJUZ2tNV0JNK0dyQmN4YndHM29G?=
 =?utf-8?B?VTVLU2VlczM2UVZsNlQ0U0FvTkVpNy9PV3pJa2U3bXNhZVRSU1YvZGRBR1M0?=
 =?utf-8?B?UmhxTStqajMvb3VZalB1TjR3UTBTZVkyc05zdGI5T0JTa0JsQVlUSldKTFVR?=
 =?utf-8?B?UUMzV3h0amZITXR3V0pjNThzNCsrWXlTVjYzU3BNdjdXZEZpcGNnWGxxeEJn?=
 =?utf-8?B?SG5ralpRTk41d0lSVEYvWUs5Y0N5U2llcWdseEZQcDl2VUMwaklVa014c1V3?=
 =?utf-8?B?MGhvWFF5S2tsc0E1TmxlN0JKeUExRWNkOWhzcEFQU09KWkNzL3h5SnBZaThu?=
 =?utf-8?B?Mkd6ZmJYWWw3a1BFbUZLWXR0TzlMM1NFZklWc2l1NHhwMjVHRU1GRWU2cHh4?=
 =?utf-8?B?ME0wRlJpVmVDOGdUb3pNU3dWZ2NibUVxUit6TjhtblF3M0s4SlpSYnBzeGd4?=
 =?utf-8?B?UlEvOVdOdGNXNWkxenBnMTgxVHNuTHZMU0F0YVVPdEl2TTdUSlR2VkxGNTlw?=
 =?utf-8?B?ajFjRE1aaU5SMjFlRFBWU09wYzNYQkE4VUFRcVBHUjA4a3d2eXprajlYNkhS?=
 =?utf-8?B?V1FXODBUa0FNQ0diUjAxTUVBQUszTDBMSThBOWVZdTRQazdla2dsczN0bVFW?=
 =?utf-8?B?K0QrZERPUEVCelRpQXFIT1VLazdOejRqRm15SHBEU216ZkJjQU5SSklZbE55?=
 =?utf-8?Q?mgtLvw/LmhHBbElQ=3D?=
X-Exchange-RoutingPolicyChecked: mncGBjpIRYs6hDYQGJCpxD/wI+VghUsT54RF5TfXwvIHNVV1IeJg4iFoWdC9WM/hUt8Cu89IWoyRYSHTPfDEOgHhm6twG6nUIF+wZP5ygfkDGV70L1NOX+7ewDqGnA1HzNx84f1wGw8nkTmPSO1dY9ajMA/aMKhSjWCgoDkvjDn16RMdQV1Ido6JhF4NBef3MEAWcw0Y3zNDhxjned+0g543HGYmjlsYkN/9UaarijbmpaOXGkZqvD8mD3NzvSie816jIbPbvENt8Po1/ylTLuLhd6ht0mnPoYkD2j4IsP+IWEXauK0GvvZMd1H2fHf/OFiZU3iDDjKJHBJiM4eyBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ad371711-2143-460d-a907-08df605677a3
X-MS-Exchange-CrossTenant-AuthSource: IA3SPRMB0044.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 18:07:40.2605 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b20FkRttAxsjfwKqHkh8gbYe2qmQR/Wd6Fq379pm5FNR9NO7KBagUR+T6SagUyyLAYB10utOvKsnN9QsIdKo+waZ9do7220eCBUy8vBl9yE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/2026 10:23 PM, Ivan Fedyunin wrote:
> The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
> half of the received packets once the link has been down for ~25 seconds
> and comes back, until the port is reset. Drops of ~2 seconds do not
> trigger it.
> 
> Packet loss after a 25 second link loss, on 7.2.12:
> 
>    K1 enabled:   42-64%
>    K1 disabled:  0% (0 of 2500 packets)
> 
> Disable K1 by default on this system.
> 
> The problem was diagnosed and tested on the affected laptop with an AI
> assistant (Claude), which also wrote this patch and changelog.
> 
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>

Thanks for the patch, Ivan. I have a series I'll be sending out with 
another addition to this list, so I'm going to bundle this patch with 
it. Just wanted to give you a heads-up so you know why you'll see it 
submitted again so soon.

Thanks,
Tony

> ---
> BIOS 1.16.2. When it happens, the link comes back like this:
> 
>    NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
>    NIC Link is Down
>    NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None
> 
> Disabling EEE does not help. Same loss with two link partners
> (AX88179, RTL8153).
> 
> Built and loaded on 7.2.12: K1 is off by default with the patch and on
> without it.
> 
>   drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -61,6 +61,13 @@
>   
>   static const struct dmi_system_id disable_k1_list[] = {
>   	{
> +		.ident = "Dell Latitude 5450",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
> +		},
> +	},
> +	{
>   		.ident = "Dell Pro 16 Plus PB16250",
>   		.matches = {
>   			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),

