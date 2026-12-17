Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998B1606A32F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 17:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=huEP8TZ2;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nUzZn7Dd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BF2560F3E;
	Thu, 17 Dec 2026 17:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yz9eRqavlHaE; Thu, 17 Dec 2026 17:50:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2965260F60
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529800;
	b=gsUV1A4d7sYIsRXZuUrdQeqfTBne4ZhzbevCpa7s5EM9Ah+dvEBZIDjBA+VhjRNLPgzm
	 etB3ABivfvuJOuvXswVmPPfMYhTmx14R4aGHXphMZtZf1eHdJzPb+GFaSj6KS4jpFiGQq
	 Q3rzPjj2st4IKPIOz0+60KB2N9iKTbuEcln5uilJPaZsTYnEMEkgdslFvxNCN4Q0WBgbi
	 wodxP/oh6bgukutQbO8KNAQZcLHgih5lVPqNzFbW6rCf8cT310VPFtA864RXo+lBEHAs+
	 TlxfPMAFTQff1tH6MamB12RGHPMRiBsEJIVPpyia16yz9cF+olv9MQ3qFaCWoFxN4aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=psIkD3b17wqICtSqrjvnxJy3oVbqbyKeoI1TtoPy9x0=;
	b=C1UabU89S8+4jGS7dHVGiPK+6mRVKMb5y3ts2m/2SUHq4hcxUjyzFqRgSvbOl50MJscM
	 z3dMJdSKlwc8qsgYshb5zOT9pdHJwufG8tjHn46+pysJ/WLTBxbLbgmUd213196c4unD8
	 32e3e7QSssa0HOfelgruR9JlIhkKN8hkVBqoLvtFAjZ0/hMS8WJfJqc+k946GB3mvaZXz
	 UoQq5MO9bdkQliEVkPooyQ5yzMScKsmg+d+yO9CigJ6GtSZYXqJaFmLFvxOZ7fmW/+Pm4
	 UmzotuFNZ69gk7vF1h/RPOSDnrM0uirM8QNRjDDUFLvNA2AFV2skAOj3fjAc3j981zw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797529800;
	bh=psIkD3b17wqICtSqrjvnxJy3oVbqbyKeoI1TtoPy9x0=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=huEP8TZ2N1+ELffItj2FIP+jrnvM3JRmR7iRqSGV//d2q7igAMXBJafLAQWoggx//
	 NOLIu8/ApKR4mAgHepqgIdEBVXrMVAHPtvip9eRs/lJ1HceB/ocoh7hZ8I2oAEDsnm
	 A2lDLRtLtHUadOqN7EhxmujNIydIJ2uXA11wIvvL4IbxCYDAdL1YWsIUCzUQOFlz1I
	 E5t+xVka3fbRhxbCe1oYeNJdimodOveyBo3u+BWHYWcdZMorVsfqnf/8ZiG4u8XDjR
	 9xhSWO9Xlh9D29Si6nrq3URHRfbE2UcqJ1B6WuYwDq3zrUxi38XnZaGwVqDWXkoGhP
	 FkYd8JajAIsDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2965260F60;
	Thu, 17 Dec 2026 17:50:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 46E5275E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:49:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2C91F8227A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DP2TuMUzX3Hq for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 17:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC92682273
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=nUzZn7Dd
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC92682273
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 17:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797529797; x=1829065797;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=psIkD3b17wqICtSqrjvnxJy3oVbqbyKeoI1TtoPy9x0=;
 b=nUzZn7Ddv/yErVAf7VapPd8dLePnO3s8ZPa6AFoRhu3u53CAZ4YTjUM2
 Yi29cie5dJYfl981KrDN+BB4FPUk96xUEnvOEIqj8NYTdzDkbFUTpDUc3
 I+PuloMpGOBsHZSsvlf49MUC6mKq1l4Ujhl3kDgN8Jdy8vabxJp49c6Fm
 MRNy9z9alpqt/zC7ezbSXyqxp6WwaTMd/HHs8Gm0V1Dn6+7j/FZbe8obp
 w7yrynp7cKLJPdGQzLpFxkdztwXsC58TuXfZeDow61AqC2D6KU01A3nJW
 AberXqzd+mHa9KQv64X/j1lENbdUSmo6+VvnygjiHRL6XEN2w2huQ9Bng Q==;
X-CSE-ConnectionGUID: gPnPDalmQKKb8qrXQyj2MQ==
X-CSE-MsgGUID: mCX40AvDS6K+yj32m1ICPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6693368"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6693368"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:49:56 -0800
X-CSE-ConnectionGUID: wzISIoyJR4uFQhpx3CGGzA==
X-CSE-MsgGUID: vsxrkmG1RhWQnOLfaQOvog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17504869"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:49:57 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:49:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 09:49:55 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.44) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:49:54 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by SA2PR11MB5209.namprd11.prod.outlook.com (2603:10b6:806:110::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 17:49:52 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 17:49:51 +0000
Message-ID: <de2a4f0c-140a-481c-8f6a-b61665c0e070@intel.com>
Date: Thu, 17 Dec 2026 09:49:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v6 6/6] ice: use struct timecounter for E825
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-6-0ec1a718cb8a@intel.com>
 <sashiko-outbox-274321@kernel.org>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-274321@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0383.namprd04.prod.outlook.com
 (2603:10b6:303:81::28) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|SA2PR11MB5209:EE_
X-MS-Office365-Filtering-Correlation-Id: 41265628-ffd8-42e8-b0c0-08df5c6626b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|5023799004|11063799006|4143699003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102124527099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Ei3Xq5kNI01dzjWzA8Ss414Z1eRS8qvaLPbOxKK2JgoqZzF6DjzhJfN9Mxp3ACvl0EWr3gGGYVQtjJWZMam7EDU12KiOxOEwLP5zCu8LgE6ws6oRe75YBAwLDFStslvmSiCW52h4RZ6qzkNuDLufswlzWDFXyU0yARZOc4ip1Aqy6MZ2kOkNgvA8X8eOx+EkC2lNsVWoKUXjddSmj6HFAlzSjByqfz8z6Y7anATljSn1g9AIi9WqZZ6zJdOIvj9ygQ6+Rd9KD46DRMgIYLogjPkKDSiOT/SFTxghKtkzyfAXuCXJfRurJfbOmWqbzyvi5M/sfBNzXjSRnzJ81O2jUp4KW2NUDooNopoj0rtmlqGCKI/4BkjeC/Puil/VB+h/+25oaMvFzUnmPjSnGfQ8YC5bVI7+jkCy5LOeb7JiRDrI8B0MdjSzOZf94MztS/lmCge0X9VLyzTkl2bXm7+KhK3boawzh5qRbjsUzm702JIpRls7kyds1p5Mp8sWRiR/+qUN+PP655MxLuXxGHGZTD2iH0c2KA9dllxtydH+jk+J0QsFw2VUffvVatfT54MhqtQt02F9IzsIMDgwiMtfkryKpI8CG5dU7lZ1x4mEgfGfZ/uN945EUZkgAVQb28a3CbfCbJJCYYE5m8VaBS6cZuMSNrWjggp7yEYPfH4HNQ0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102124527099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWtCQlM3eEZkL29zbXVXS0NOU3hrM2htTUczYzNJR3dET3NaVHhQU3lMb1NB?=
 =?utf-8?B?ZUQ1UUFDM3ZicDRuSU5mWkVPV0hFOFZ0WEtuSkZ6Yi96Nm5Gell1cXlPWnAr?=
 =?utf-8?B?UFpFVnBKazgrbWlzalc4Wk00dmZVSlJ0cnZ4bXRrSTRDU0hoc3ZtZjdXU0NX?=
 =?utf-8?B?aGtyNUo4eklvNm5BejN6azFTcUxUQzZqMmphVTZIS09XVE0zMmh6Q0NiRUln?=
 =?utf-8?B?dzc4UDdaclFUYmpVWjlKbjdFN2hvMFNKTkNSdFNJVEd6cm5TTE9IdkJsR0pr?=
 =?utf-8?B?QmY4dE5IMnI0VTFCZHNzU3kxc2VQNG00VkZZR3g3NDhMMnF6R3FON3JQT1gw?=
 =?utf-8?B?ZEZTUjVzSGcxZ1FJSVI5dkNpdDl5SC92S1RvaElkY05NUncvbzVQbUlUYU9U?=
 =?utf-8?B?T01PSDArQUU3WjVKRHZ0eTRwV0xHRTN3Q3JWT1BxZVN2M3dZR1RkR0daYnFy?=
 =?utf-8?B?Rm5ERHZscHh5K0NhZVN1dEQzNTU2c0I1Q2Vqa0VvOWJQdkhSTGljSFdMKzJU?=
 =?utf-8?B?MjBZOUJrdXVBUjZxTExWdU1HZW9XWHFUUGdxYWY3SWkvUUg3dXNKZUkrdXBq?=
 =?utf-8?B?bndhTUJ3dk0ydElSVFZmTEYyTFpYbWh2d3p1TmdtaytWUDJFNEFHRXdBQzRa?=
 =?utf-8?B?QzRnUlFsdmF4SGtwc2R5TW5JRVlCc3ROYVlzanB4RFVOVGk2RytFelZJaElJ?=
 =?utf-8?B?U3krZUFRb1o5TkhVY2UwNFNQUmlZZmdxang5aExqQVhMSWVML1ZPMnFtd3Rv?=
 =?utf-8?B?M1V6U0xGVUpsd2NsUmk1TGRCUjA3MHNReExxbWdvdjhqNGNadUVNcEZNcHVL?=
 =?utf-8?B?TEowRVZZWmtjNVkzV3ZLTmpubzl6RWZjeS9QQ3p3bXBZcGtxZDdXRjJVdm9r?=
 =?utf-8?B?VHhYTzNQNmZMUzJBZkdBT1R3aHFZS081NDBXNkpHK3YvVnJ2ME1xZDM3Y29L?=
 =?utf-8?B?eHJYeVB5c1Z1T0k0RmwxMFFHdUpIOURVSHMzQmsvN0dFb1VOR1VyQjE4Ujk0?=
 =?utf-8?B?NHNYQzB3VWVRSnhyaTB6ak1nKzVlbnVnQWk4d1RqMlRkSWRJSjQwQ0M1bFJ5?=
 =?utf-8?B?a3ZGNzJYTEZHUUJqRDVaUkcrdi9wQ0pTTW5Mdk1IaXRDUHRoUGZZMUNEVVAr?=
 =?utf-8?B?WERXcXkwMnl2QlRITVFrdzFzaXcySXk4NjhlZGFST1ovZzFBcndJYkRZTU05?=
 =?utf-8?B?dGZ6YVhaeDBORkxUb3hQcXBUSC9nVW5zcmtpemR4VEJEMXcvQUNOYnhHbkU2?=
 =?utf-8?B?QjA1NWZzY2tXK1VYV3JtTTRQVGo4dnpkRy9BdWROcFJBSzBtTHlKY1ZmM1VI?=
 =?utf-8?B?MXhSRGJ2bUhVMnNaeXZXdEhqbWQ2djdjdmFxcjFEbStwWEpGbG45bExWemxI?=
 =?utf-8?B?OFNvdXlaQ281MjdTdWFjbTFDMEZvbUJxOXlUQnZEZzVhQzJTZzBCdnFicnQ1?=
 =?utf-8?B?OXdUZ1l2U2JaeVc2K2x3WVRaWFhGaTRhUmxQTm95dllnT09HS1g4eUNNNUE5?=
 =?utf-8?B?WjNOR3M0LzRaNlBYdHorcGxsVmdIOUpzdTQ0K1VreXE5eThhZjBkL3ppM3pS?=
 =?utf-8?B?eDE4dmU3L3RRN0V1RnNlNWlzTm1lc0ppVE01NGN1S0VJditaRW5DbDBQdUhK?=
 =?utf-8?B?ZUloV2dhZEdWWjd3MHBTYU9oUk50MDZLd2cwdmhGbWdReXdaa1I3Rm43aStz?=
 =?utf-8?B?N3c3RVpENzk0aDlhZDJwM0xUYWluU3JTZ0lYL1A1S2ZFMjRwemZwUE9LeWhZ?=
 =?utf-8?B?ai9HT0YxYnBZYU9McjNtSE1NdzRTMCswQ2FyaTZTVXZHTnNhNUpWVDJJdnhl?=
 =?utf-8?B?a2wxNEZZWGZKZmZuNXo2NVBvNjNueVBtSDIrZE5NK2d2NHNzTGFYcTlPU1p0?=
 =?utf-8?B?VXRFcXJhMXAzcjUvS0lnLzAwbFB2TEJnRmNzMDErQ1pXNGtPdFNFMXl4allH?=
 =?utf-8?B?V1NScVdBZ3lKNHZwemEwT2g1eVI2a0d5Rk9pZUZ5TmwvNWJRbkN6VXc0SXlZ?=
 =?utf-8?B?TjNQSmdDRTFsLzdtblJuQUVRNEJWVUZXZ2FvUkw3RTdwWUFVcWI0em9GaGpr?=
 =?utf-8?B?OFE3dStLa1FqS1AxK2RUZlZsRVNGV3BSWDhpbC82aVo2ZWlPb0FzRWRKYnJG?=
 =?utf-8?B?d283VjlHclpPT1Mrb2k4YWRIS0R0aWRnaUF3bmNuSXdvcEZ6WDUxa25BQmlw?=
 =?utf-8?B?MWpELzVCUWlodzlpLzdLUHl3S2xvcVpmdFB3OEtPSVFZMU9mSk1vajN4VjlJ?=
 =?utf-8?B?bFhMRmJld2kwZHNGY1hwM0RuTXJTdU9CUDBlZ041WnB5QkFaT2RRYmlNU3Fv?=
 =?utf-8?B?ZnhhcmkxbXJEWDBKZFgrTDFUOGhwMDdHRUwwR2MrOW9zYjVzZ3l6TnZPanRl?=
 =?utf-8?Q?FNPUpUYjELDjY1eA=3D?=
X-Exchange-RoutingPolicyChecked: XOZyL370gs5aNFk6yZjtkqR0v5cpW+cg0xcdwYw5UN92CmZdLQeF2a4AH1OoyonBOJJYtB7jNphuXeE5DQeycmgcMhQMU3zUFXDvObfpRMIYTz5cx7Pfx/dbR3590GeoytlqohFTI2dd4VCWWXGD5epabz+0Ayk7I2gUQzwjmPGqDyBgJIW2TwJk9aympKxCNFK7Ro8bJ6E619q69I+b2/Q8WfukWfMmXvsjSXiG5HcsXOltirC0Og597cRW/WaNelQCZZ3fvjb/Ld7P0M0P94jwpWYqkFnqzUKaJoV+kjWMtMH+MXU2yFgC7zr3rN1BsAoOVeHCC4lx1FHATFPWCg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 41265628-ffd8-42e8-b0c0-08df5c6626b0
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:49:51.8368 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d6nLjaelgBIzHZVfl1BrumUw0c21drC+PyY+88cgrB4FvNhpV2hpHQiCP+hszy/k5Hhp39WITK9vNJUzFbohAKvlP+zoImtj5GQ9eXIoNYk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5209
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [High] ice: 32-bit cyclecounter mask corrupts PHC phase and
>   gettimex64_tc()
> - [High] ice: ice_ptp_suspend() leaves non-freezable ptp.work running in
>   D3
> - [Medium] ice: ice_ptp_resume() omits marking Tx trackers stale in
>   timecounter mode
> - [Medium] ice: ice_ptp_gettimex64_tc() ignores ptp.state and
>   update_time validity
> - [Medium] ice: ice_ptp_read_cycles() can UAF dangling adapter->ctrl_pf
> - [Medium] ice: unlocked ptp.state TOCTOU in settime64_tc() and
>   adjtime_tc()
> - [Medium] ice: unsynchronized phase addition races in
>   ice_capture_crosststamp()
> - [Medium] ice: disabling VIRTCHNL_VF_CAP_PTP breaks E825 VF PHC reading
> - [Low] ice: reloading phc->use_timecounter across barriers risks
>   -Wmaybe-uninitialized
> --
> 
> commit f01815f6187fec890bc9e4cac0db829a4beebd52
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: use struct timecounter for E825
> 
> This commit switches E825 devices to use struct timecounter and struct
> cyclecounter for PTP clock adjustments and timestamp extension instead of
> adjusting the hardware timers directly.  It adds timecounter-specific PTP
> callbacks, phase-offset compensation for external timestamps, periodic
> outputs, cross-timestamping, and TxTime, and disables VF PTP support when
> timecounter mode is active.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
>> index 29be4c7c7d930..469b1fa86e119 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
> [ ... ]
>> @@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void *init_param)
>>  	INIT_LIST_HEAD(&adapter->ports.list);
>>  	mutex_init(&adapter->ptp_lock);
>>  
>> +	adapter->phc.cc.mask = CYCLECOUNTER_MASK(32);
>> +	adapter->phc.cc.mult = 1;
>> +	adapter->phc.cc.shift = 0;
>> +	adapter->phc.cc.read = ice_ptp_read_cycles;
> 
> [Severity: High]
> Does using CYCLECOUNTER_MASK(32) here corrupt the timecounter phase and
> ice_ptp_gettimex64_tc() whenever periodic updates are delayed?
> 
> ice_ptp_read_cycles() returns the full 64-bit MAC timer, which
> timecounter_read_delta() stores unmasked in tc->cycle_last while masking
> (cycle_now - tc->cycle_last) to 32 bits before updating tc->nsec.  If at
> least 2^32 ns (~4.295s) elapses between ice_ptp_update_cached_phctime()
> calls, such as during an ICE_RESET_PFR where ice_ptp_rebuild() skips
> ice_ptp_rebuild_owner(), tc->nsec drops multiples of 2^32 ns while
> tc->cycle_last advances by the full delta, permanently shifting
> ice_phc_get_phase() backwards and desynchronizing active periodic outputs
> and timestamps until a manual settime64 or non-PFR reset.
> 
> Separately, ice_ptp_gettimex64_tc() reads only 32-bit GLTSYN_TIME_L and
> passes it to timecounter_cyc2time().  If periodic work is delayed past
> 2^31 ns (~2.147s), timecounter_cyc2time() treats delta > cc->mask / 2 as
> backwards, making clock_gettime() jump backwards by 4.295s.
> 

Once again: This is a fundamental design of timecounter, and either we
accept this risk (as all users of timecounter do) or we use a different
solution. I think this is acceptable.

>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index f874d688af7d9..9d099ece564d1 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> @@ -295,6 +295,129 @@ static void ice_ptp_clear_update_time(struct ice_pf *pf)
>>  	}
>>  }
> [ ... ]
>> +u64 ice_ptp_read_cycles(struct cyclecounter *cc)
>> +{
>> +	struct ice_adapter *adapter;
>> +	struct ice_phc *phc;
>> +	struct ice_pf *pf;
>> +	u64 time;
>> +
>> +	phc = container_of(cc, struct ice_phc, cc);
>> +	adapter = container_of(phc, struct ice_adapter, phc);
>> +
>> +	pf = adapter->ctrl_pf;
>> +	if (!pf)
>> +		return phc->tc[0].cycle_last;
>> +
>> +	time = ice_ptp_read_src_clk_reg(pf, NULL);
> 
> [Severity: Medium]
> Can ice_ptp_read_cycles() dereference a dangling adapter->ctrl_pf?
> 

This is a known issue that has a lot of work from Sergey to attempt to
address, but it has been difficult. Its pre-existing and I don't think
I'm making things any worse with this series.

> Neither ice_ptp_release() nor the err_exit unwind in ice_ptp_init() clears
> adapter->ctrl_pf to NULL.  If the clock-owning PF is unbound while a
> sibling PF keeps the shared ice_adapter alive, adapter->ctrl_pf points to
> freed memory; if that PF is then re-probed in safe mode (skipping
> ice_ptp_setup_adapter()), ice_suspend() or ice_resume() still invokes
> ice_ptp_suspend() / ice_ptp_resume() and reaches ice_ptp_read_cycles(),
> passing the freed ctrl_pf to ice_ptp_read_src_clk_reg() and causing a
> use-after-free.  Clearing adapter->ctrl_pf on teardown and init failure
> would prevent this.
> 
> [ ... ]
> 
>> @@ -343,7 +472,7 @@ static void ice_ptp_clear_update_time(struct ice_pf *pf)
>>  static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>>  				 u32 in_tstamp, bool rx)
>>  {
>> -	u64 ns, cached_phc_time;
>> +	u64 ns, cached_phc_time, cycle_last, nsec;
>>  	u32 delta, phc_time_lo;
>>  	unsigned int seq, idx;
>>  	ktime_t update_time;
>> @@ -354,7 +483,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>>  		idx = seq & 0x1;
>>  
>>  		update_time = phc->update_time[idx];
>> -		cached_phc_time = phc->cached_time[idx];
>> +
>> +		if (phc->use_timecounter) {
>> +			cycle_last = phc->tc[idx].cycle_last;
>> +			nsec = phc->tc[idx].nsec;
>> +			ns = timecounter_cyc2time(&phc->tc[idx], in_tstamp);
>> +		} else {
>> +			cached_phc_time = phc->cached_time[idx];
>> +		}
>>  	} while (read_seqcount_latch_retry(&phc->seq, seq));
> [ ... ]
>> +	/* The timestamp was already converted for timecounter mode */
>> +	if (phc->use_timecounter) {
>> +		if (rx)
>> +			ice_trace(rx_hwtstamp, phc->use_timecounter,
>> +				  cycle_last, nsec, 0, in_tstamp, ns);
>> +		return ns;
>> +	}
> 
> [Severity: Low]
> Can reloading phc->use_timecounter across the seqcount barrier trigger
> -Wmaybe-uninitialized warnings for cycle_last, nsec, ns, and
> cached_phc_time?
> 
> read_seqcount_latch_retry() executes smp_rmb() and ktime_get_coarse_boottime()
> is called before the second check, so the compiler cannot prove both loads
> return the same value.  The same pattern occurs in ice_ptp_cfg_perout()
> for tc_phase across div64_u64(), which is an extern call on 32-bit builds.
> Caching phc->use_timecounter in a local bool in both functions avoids the
> hazard.

use_timecounter is never changed after the adapter is intiailized. I can
try to make the compiler happy though.

> 
> [ ... ]
> 
>> +static int
>> +ice_ptp_gettimex64_tc(struct ptp_clock_info *info, struct timespec64 *ts,
>> +		      struct ptp_system_timestamp *sts)
>> +{
>> +	struct ice_pf *pf = ptp_info_to_pf(info);
>> +	struct ice_phc *phc = &pf->adapter->phc;
>> +	struct ice_hw *hw = &pf->hw;
>> +	unsigned int seq, idx;
>> +	u32 cycles;
>> +	u8 tmr_idx;
>> +	u64 ns;
>> +
>> +	tmr_idx = ice_get_ptp_src_clock_index(hw);
>> +
>> +	do {
>> +		seq = read_seqcount_latch(&phc->seq);
>> +		idx = seq & 0x1;
>> +
>> +		/* We only need the lower 32 bits to convert using the
>> +		 * timecounter, so avoid unnecessarily reading the
>> +		 * GLTSYN_TIME_H register.
>> +		 */
>> +		scoped_guard(spinlock, &pf->adapter->ptp_gltsyn_time_lock) {
>> +			ptp_read_system_prets(sts);
>> +			cycles = rd32(hw, GLTSYN_TIME_L(tmr_idx));
>> +			ptp_read_system_postts(sts);
>> +		}
>> +
>> +		ns = timecounter_cyc2time(&phc->tc[idx], cycles);
>> +	} while (read_seqcount_latch_retry(&phc->seq, seq));
> 
> [Severity: Medium]
> Should ice_ptp_gettimex64_tc() check pf->ptp.state and phc->update_time[idx]
> before returning a timestamp?
> 
> Unlike ice_ptp_settime64_tc(), ice_ptp_adjtime_tc(), and
> ice_ptp_extend_32b_ts(), this callback never checks for ICE_PTP_READY or a
> non-zero update_time.  During a reset or after a failed ice_ptp_rebuild()
> (which zeros update_time and sets ICE_PTP_ERROR while leaving pf->ptp.clock
> registered), it converts a stopped or zeroed GLTSYN_TIME_L against the stale
> timecounter and returns 0 instead of -EIO, feeding bogus timestamps to
> ptp4l/phc2sys.
> 



> [ ... ]
> 
>> +static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
>> +				const struct timespec64 *ts)
>> +{
>> +	struct ice_pf *pf = ptp_info_to_pf(info);
>> +	struct ice_phc *phc = &pf->adapter->phc;
>> +	struct ice_hw *hw = &pf->hw;
>> +	u64 ns;
>> +
>> +	if (pf->ptp.state != ICE_PTP_READY)
>> +		return -EIO;
>> +
>> +	ns = timespec64_to_ns(ts);
>> +
>> +	mutex_lock(ice_hw_to_ptp_lock(hw));
>> +
>> +	ice_ptp_disable_all_perout(pf);
>> +
>> +	ice_phc_init(phc, ns);
>> +
>> +	ice_ptp_mark_all_tx_tracker_stale(pf);
>> +
>> +	/* Reenable periodic outputs */
>> +	ice_ptp_enable_all_perout(pf);
>> +
>> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
> 
> [Severity: Medium]
> Can the unlocked pf->ptp.state check in ice_ptp_settime64_tc() and
> ice_ptp_adjtime_tc() race with ice_ptp_release() or
> ice_ptp_prepare_for_reset()?
> 

This is also a known issue that pre-exists this series, and we have a
lot of work to try and clean it up. In my opinion it is worse to leave
the real known issues with clock adjustment on E825 open while we circle
for months trying to resolve all these possible tiny issues. The locking
cleanups are extremely hard to get passed Sashiko (which is good, when
writing new code...) But its very slow and ultimately means we delay
fixing real issues for theoretical or extremely rare issues.

> CPU0                              CPU1
> ice_ptp_settime64_tc()
>   pf->ptp.state == ICE_PTP_READY
>                                   ice_ptp_release()
>                                     pf->ptp.state = ICE_PTP_UNINIT
>                                     ice_ptp_disable_all_perout()
>                                     ptp_clock_unregister() /* waits */
>   mutex_lock(ptp_lock)
>   ice_phc_init()
>   ice_ptp_enable_all_perout()     <-- re-enables outputs after teardown
>   mutex_unlock(ptp_lock)
> 
> Neither ice_ptp_release() nor ice_ptp_prepare_for_reset() holds
> adapter->ptp_lock.  A concurrent settime64 or adjtime can leave periodic
> outputs (and E825C CGU 1PPS) enabled after teardown, or read a disabled
> GLTSYN_TIME register during reset and overwrite phc->tc and
> phc->update_time.  Checking pf->ptp.state under adapter->ptp_lock and
> serializing reset/release state transitions under the same lock would close
> this race.
> 
> [ ... ]
> 
>> @@ -2271,6 +2566,11 @@ static int ice_capture_crosststamp(ktime_t *device,
>>  	ts_lo = rd32(hw, cfg->dev_time_l[tmr_idx]);
>>  	ts_hi = rd32(hw, cfg->dev_time_h[tmr_idx]);
>>  	ts = ((u64)ts_hi << 32) | ts_lo;
>> +
>> +	/* Account for timecounter phase offset if necessary */
>> +	if (pf->adapter->phc.use_timecounter)
>> +		ts += ice_phc_get_phase(&pf->adapter->phc);
>> +
>>  	*device = ns_to_ktime(ts);
> 
> [Severity: Medium]
> Can ice_capture_crosststamp() return a mismatched device/ART pair when
> racing with a reset or clock step?
> 
> CPU0                              CPU1
> ice_capture_crosststamp()
>   /* HW latches ART and U */
>   ts = U
>                                   ice_ptp_rebuild_owner()
>                                     /* GLTSYN_TIME reset to ~0 */
>                                     ice_phc_init(phc, T + dt)
>   ts += ice_phc_get_phase(phc)    <-- adds post-reset phase to pre-reset U
> 
> Unlike ice_ptp_gettimex64_tc() and ice_ptp_gpio_enable(), this function
> latches the hardware counter and adds ice_phc_get_phase() in two
> unsynchronized steps.  Preemption between them across a reset or a
> concurrent ice_ptp_settime64_tc() / ice_ptp_adjtime_tc() pairs the latched
> ART timestamp with a device timestamp shifted by device uptime or a
> post-step offset, disturbing PTP servo synchronization.
> 

>_> If I use the retry loop outside I guess we'd need to completely
re-run the capture.

> [ ... ]
> 
>> @@ -3302,16 +3617,24 @@ void ice_ptp_resume(struct ice_pf *pf)
>>  	if (phc->update_time[0]) {
>>  		s64 delta = ktime_sub(ktime_get_boottime(), phc->update_time[0]);
>>  
>> -		ns = phc->cached_time[0] + delta;
>> +		if (phc->use_timecounter)
>> +			ns = phc->tc[0].nsec + delta;
>> +		else
>> +			ns = phc->cached_time[0] + delta;
>>  	} else {
>>  		ns = ktime_get_real_ns();
>>  	}
> 
> [Severity: High]
> Can ice_ptp_periodic_work() run while the device is in D3hot and corrupt
> phc->tc[0].nsec and phc->update_time[0] before ice_ptp_resume() uses them?
> 
> PM suspend/resume                 kworker (ice-ptp)
> ice_suspend()
>   ice_ptp_suspend()
>   pci_set_power_state(D3hot)
>                                   ice_ptp_periodic_work()
>                                     ice_ptp_update_cached_phctime()
>                                       timecounter_read(&phc->tc[0])
>                                         rd32(GLTSYN_TIME_*) -> 0xffffffff
>                                         /* overwrites tc[0] & update_time */
> ice_resume()
>   ice_ptp_resume()
>     ns = phc->tc[0].nsec + delta  <-- restores from corrupted timecounter
> 
> ice_ptp_init_work() creates pf->ptp.kworker with flags = 0 (non-freezable),
> and neither ice_ptp_suspend() nor ice_prepare_for_shutdown() cancels
> pf->ptp.work before entering PCI_D3hot.  On any suspend longer than 500ms,
> the periodic worker reads 0xffffffff from D3hot (or spans a >4.295s gap on
> early wakeup) and overwrites phc->tc[0].nsec and phc->update_time[0],
> permanently corrupting PHC time after resume.  Cancelling pf->ptp.work in
> ice_ptp_suspend() and requeuing it in ice_ptp_resume() would prevent this.
> 
>> -	err = ice_ptp_init_time(hw, ns);
>> -	if (err)
>> -		dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resume, err %pe\n",
>> -			ERR_PTR(err));
>>  
>> -	ice_ptp_reset_cached_phctime(pf);
>> +	if (phc->use_timecounter) {
>> +		ice_phc_init(phc, ns);
>> +	} else {
>> +		err = ice_ptp_init_time(hw, ns);
>> +		if (err)
>> +			dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resume, err %pe\n",
>> +				ERR_PTR(err));
>> +
>> +		ice_ptp_reset_cached_phctime(pf);
>> +	}
> 
> [Severity: Medium]
> Should the timecounter branch in ice_ptp_resume() also call
> ice_ptp_mark_all_tx_tracker_stale(pf)?
> 
> The legacy branch calls ice_ptp_reset_cached_phctime() which marks all Tx
> trackers stale, as do ice_ptp_settime64_tc() and ice_ptp_adjtime_tc().
> Because ice_resume() schedules ICE_RESET_PFR and ice_ptp_rebuild() skips
> ice_ptp_rebuild_owner() for PFR, any pre-suspend Tx timestamps stay
> unflagged and can be extended against the new phase offset.  This branch
> also skips resynchronizing the PHY timers on resume, leaving them
> unsynchronized until a later link-up triggers ice_ptp_link_change().
> 
>> diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.c b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
>> index b76b1320951a3..4780f4b86bb5a 100644
>> --- a/drivers/net/ethernet/intel/ice/virt/virtchnl.c
>> +++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
>> @@ -326,7 +326,12 @@ static int ice_vc_get_vf_res_msg(struct ice_vf *vf, u8 *msg)
>>  	if (vf->driver_caps & VIRTCHNL_VF_OFFLOAD_QOS)
>>  		vfres->vf_cap_flags |= VIRTCHNL_VF_OFFLOAD_QOS;
>>  
>> -	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP)
>> +	/* Do not enable VF PTP capability on devices which use a timecounter.
>> +	 * Proper support for these devices requires extensions to the
>> +	 * virtchnl interface that have not yet been developed.
>> +	 */
>> +	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP &&
>> +	    !vf->pf->adapter->phc.use_timecounter)
>>  		vfres->vf_cap_flags |= VIRTCHNL_VF_CAP_PTP;
> 
> [Severity: Medium]
> Does stripping VIRTCHNL_VF_CAP_PTP here unnecessarily break VF PHC clock
> reading on E825?
> 
> While VF Rx timestamping (VIRTCHNL_1588_PTP_CAP_RX_TSTAMP) requires
> virtchnl changes for timecounter mode, ice and iavf already negotiate
> VIRTCHNL_1588_PTP_CAP_READ_PHC independently.  Keeping VIRTCHNL_VF_CAP_PTP
> enabled, omitting only VIRTCHNL_1588_PTP_CAP_RX_TSTAMP in
> ice_vc_get_ptp_cap(), adding ice_phc_get_phase() in ice_vc_get_phc_time(),
> and gating ena_ts in ice_vc_cfg_qs_msg() on vf->ptp_caps &
> VIRTCHNL_1588_PTP_CAP_RX_TSTAMP would preserve guest /dev/ptp* clock
> synchronization without any virtchnl or iavf changes.
> 

IMO its not worth exposing the clock if you can't support the Rx
timestamps. Its simpler to disable the whole thing. Just adding the
phase in ice_vc_get_phc_time() is not sufficient to correct timestamps,
and I'd rather just say "This whole feature isn't supported" than saying
"this feature will partially work but in a useless way".

I'm looking into a different approach for suspend/resume since my
initial simple approach clearly isn't sufficient.

Thanks,
Jake

