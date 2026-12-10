Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96093606A325
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 08:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tas2Bfap;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJ12tQKb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7277440AA6;
	Thu, 10 Dec 2026 08:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FNrveK0kl4sN; Thu, 10 Dec 2026 08:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B8B2C40BA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796891378;
	b=O68ZIbTJAEAieqx/CGl8Ba0qW0erEM+tH/kzHkgZzdjT0FASQnhi9hr+f2wV1Hw9rkus
	 0OgDzG8AHNXx2dfoNqMETDgnJcZceepqXU7bFiWQ+nHpNy5kQNChvnq7w9EX3CcQrPDA2
	 H9zAEKslQAJxtAN8FdAypGGVik1yU4vgBCpYuwRlbqJ1kqvlSD7yjjkeQQk6erS3w19WS
	 myKDm7/PGa0n/FbBSvueFWr/UV7Ck2qCAa9x4kvFlXUrWdVSnEH21PnNlUW0ZIPzoa44O
	 56070seo2W49wNSjONrlvGexj+iANw7FZ2sExnPDxG++0iMq/n0gTUQ722JMZWh5Y3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796891378;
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
	bh=2KeopO3yghzipUxG35tHMtgutBw3vKaKmEzqTccmM+4=;
	b=esU1i/xuF48oGmXzUg+ZOnwtR1Ezlj9QM1I3QnN1euaroa4q9z3kDyuiqDO+iAFW+hzG
	 eTTpG5IifRvhbyCbkJi4QW6/ez67rBWHGq9AJCBVUss1KmlVx6szoDrEdEru3E91x+qvK
	 NLOdTMievaoRyuMjrADLEM2lGE8/sXOx9rw64olI3hP2cHJ4iW6L88X6y4liY03uf1/T7
	 AVzSn0EHscz4jhM7+u3ejcQCMXpkGNdPMGTEy3bAU/zz8T2Rpz9MWOa7tyRW1kN9jsmf4
	 E6+jDBxp9gdgO3vMOBhd7EiL+Xa6TNPWFOWT+w3L17vWc48kcsfslVDzxLrdtXlIR3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796891378;
	bh=2KeopO3yghzipUxG35tHMtgutBw3vKaKmEzqTccmM+4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tas2BfapVQrAo5CnMzePnhTA+72hLEAdsWFV95daH97YOhgwG0sCQxho8OomfiOJC
	 ZjveN+0BPbQWEs+ucIeP215tyR5UFArgmWPjWwvLpeDIQnIBuGcdDhrvbKe8XiWBVT
	 NeEi7onpaovTljJifHpPF4jTJdadrwl5N+g5heOvIpR0ahp0XTcs8gdXUWF+rZc9zt
	 dYEzF+fLZaIFFScIsy68ehESKxcf5B3pSYxDN0LMCcyFTZVZJmGFzUrY5wmMa7plGl
	 yIgSn/fG2zNgsDcBhdZq0/kJa/EL+z63QOx33xE+qNf2slJHJWej3FzaDU+d73sYNB
	 qVcXiNLgp0ELA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B8B2C40BA9;
	Thu, 10 Dec 2026 08:29:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27F7B426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:29:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0DFEB40602
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:29:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MdiPcCy5i7BE for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 08:29:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 050C5405E9
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=WJ12tQKb
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 050C5405E9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796891376; x=1828427376;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2KeopO3yghzipUxG35tHMtgutBw3vKaKmEzqTccmM+4=;
 b=WJ12tQKbTQxpWPHkk9h3WBlcyxDffyBUKZ7041ZKZA0NJLBCQ4MbvRQ6
 vei+FuMxdm6FhOxrsEibqRVuON7GujA4j4W0n7y7nQm9qTxqspW/1Ey/N
 BxZ2uxSj9Lk6kpt5MJQfoOMmg1hS4lbHFJFq3HV53crAQXUkFi4hmoa2U
 bJdhXykxobAQln+x/em3IzXvnzuIxtyBJPkRZ7VUq8B7WzoZfN3bt2Wg9
 /Fa9c4takJVVmCzRYbrpnvbk/NeRhmWx/ok49lkctaIet2i+eo7E3rRsO
 SC6+TlLqp+uqSCrBtk+98mzPHRXIxFm7jMC2LpeNlYsY057Pk0dodj7av w==;
X-CSE-ConnectionGUID: qLGyBLiZTvGCKk9tHBdGJw==
X-CSE-MsgGUID: aIaSuu4eRTW+Pmn6R7zqpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5808645"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5808645"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:29:34 -0800
X-CSE-ConnectionGUID: Dhv39IDLTxys8HQPRX8/RA==
X-CSE-MsgGUID: EOJK6FMwTDalGXBqRR9ueQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16069846"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:29:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:29:33 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:29:33 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.42) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:29:32 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by MW3PR11MB4556.namprd11.prod.outlook.com (2603:10b6:303:5b::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:29:20 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Thu, 10 Dec 2026
 08:29:20 +0000
Message-ID: <1d570574-0cb6-4812-b6d4-aaafec489ad3@intel.com>
Date: Thu, 10 Dec 2026 10:29:13 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff exit
To: "Craig I. Hagan" <hagan@amazon.com>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>, 
 <tactii@gmail.com>, <aleksandr.loktionov@intel.com>,
 <moriyax.kadosh@intel.com>, <vitaly.lifshits@intel.com>
References: <20261119221548.10466-1-hagan@amazon.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261119221548.10466-1-hagan@amazon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|MW3PR11MB4556:EE_
X-MS-Office365-Filtering-Correlation-Id: 48a831b5-1e72-4be0-e753-08df5697afdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: R2MI1EGbc9cyKfDYe2DHWm9cNOMhWp8YF4g4tmY54BymiGUEZeLtHQ3I9oUypU2x0dWFTHeHxxwCXzEiqP+4JhKMbh2Wm9/kabAkWr/eHHsrtNENVY01xmL25YkZN9kGKCsuLEsndLDPBTxfsboi8i3y8UHa70TKJUDr46GRdNhbYyXVCYIboJS2XQag+gVT0bCe4sPTC1YdOQqNq743XPuv6a7HszzyGTbIqjzo4LJm7OjvpLkkcjl2tvqxJ6pFPXtkVlagCuCg2NBgBMUkQh5j6OgpPXSVFtgc1PQGT93cCLRTbe0lAK4CDVT9yhUXXZUPut02/YDyzGPsbQJ03qpXJLKnamZ93+bhJqmMhWCm1mAeyvRdFxU9YXr7K48JVKAurMYHHt2bpUVR+CRH8mSbshli4/+7TRhxJ19hkZyS2K4Vn4VZSkG5ecLIDT/CcvK+gh5G3Uv5Hodsvtr1D6CoJzmh/lZRyleZSjjT2CgkWhZmKoJgjkwsGbeT3LA+WWrEaNTqm0kKfWNjPnEdRb5kcAO+6iEUMMbHAfLwAH306eg5CF4HhWfAoEdINjl8FNKb9vBOsWJUQTgAIi/ho9dIwE9gESCis2q5iBE/N4Np43FjBwt8uwjmSFRefR21MzIOUrsS2ViTqlc9f4oGunviXbxtY3wQ4KceCCCY8hc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFpnci8wSlgrMXFqU1liY2x4Z3p5cE9EVkp2TXprcnQ3NmZITXVPM1FnUnFC?=
 =?utf-8?B?TlY0WTRSNmFyR3hjbWZGQkhoczdseCszTXBOenJ1cC9hRXo0dzk1WGthYmQz?=
 =?utf-8?B?ZUhIdDBlb1JNUG1ZRSsxVG5XRy94dGdxUFdUL1l5MGZqMk9jZUNqQmJ6VHJn?=
 =?utf-8?B?OUt0TEtJWjdOYVRFZXJHQXAxS29zOUh4ejd2V3lDQTJFKzRuWDhvTks0T0or?=
 =?utf-8?B?WGVqZnZoUXNxekdoYTVGTkVKRnl1eXhOblJMU0o0cXQxWXZHanFDcG5OYkpj?=
 =?utf-8?B?VWNrK1ZJck9ra1E2T0UxZmpNY1c2UStITm9Ra3hvZmJySXB5bHZhTFJmS0J2?=
 =?utf-8?B?ZE5vRnVYME1OMkoycnJOZE5jWllqdU50alVmeHp6NkZvaXB5T0VXdVpIWE1Q?=
 =?utf-8?B?czJZWGNhRHJmL2Q3UUpleWZOMmdnSVRUZG5lNkN3cWlkb2xjL2ZqN0s4R2or?=
 =?utf-8?B?WEUvTi9vL3RyNzVpNmZjUUpCMlNBWStXeEFpdUREeUFWOHQyMmlHOUYyc1Ri?=
 =?utf-8?B?SGFXNXhKeUVjSmc2bVEvSWxwUzFiYU53eW1iZDVwamJDVU00OGhkc1dyUWRK?=
 =?utf-8?B?NUhqZXNTcTgwYjJ1SGNrWiszSzVlVjdRdFh0bEZqcUdvT0F0QVQ0dWQwRFVR?=
 =?utf-8?B?NFFqMkw4Y25QdkhEVTRDamJOVkVFODlnSzFEeHZoQ0s2UEo3cWI5dXAyeGU4?=
 =?utf-8?B?OGtLVXBtV2ZqTk5XcWRqWldNcXFJZUZLTDFqcVN5d0lFb0IwbVRZYjR0R05K?=
 =?utf-8?B?N2ZUUDJWSkFyUlZKbndlWWJnTVk3aC9OSVNSb0VlM2xmQWhJSzZxcmpLS25W?=
 =?utf-8?B?V2doLzR0QjRuZHljV1RVOTYxb0plUEFpQUJ6NitTTU9md0I2QitNNEYwZ2R3?=
 =?utf-8?B?aWRTN25ZT1B4eUdtKzdma2YxNU9UUWM5OHBlRjJLOTJwc1NUNVNua0lQTlNm?=
 =?utf-8?B?ektFSlFOcmxDblpFQW9ZUzZiVnhBSnR0ZkZEMlY4Ti9YNkhNL3NRT0grSjJP?=
 =?utf-8?B?ZFNGcmFPLzBtSW5GRlVsM0xQdVZhMW5nbkhZSS9JbTFwTU4zVm52cGJCbVEz?=
 =?utf-8?B?SkVNTTZWYit3KzZ0ZWNNQUFtWU1XcURVNzVBVEM2RkMvUnE1WDVySklHRWc1?=
 =?utf-8?B?ZmpwcElvN0hOakI3cFl5SnRORHpqMnphREFHcTJPUkIwcjBNa3R0L3J1UHZM?=
 =?utf-8?B?K282enRGTHBoa3NZdU40ZVo0a0lwQ0RkNkhHRmFKY2dJK1Z1NHRtVC9yZU0v?=
 =?utf-8?B?MVVZMTBHdW8vSGpZRHg3RHZseVhWaE5PTXZzUEx3NS9jaTRNRFl6QUpmVlB2?=
 =?utf-8?B?T2NBTHFtQm54Y2NGclJyNzR6dS9xWkhEU3RFamdwbGd4MUJnQzMvTk4wUmlT?=
 =?utf-8?B?MGE5RUdkbTZDMjU0ajVZVUlnR0V3Rkl2UERvZjFmWG9GTWxselBxQW9qbWs5?=
 =?utf-8?B?NDRKeTlVckhOaWpwQS9tcUNBNGNsTjlEblZPam9ZclJ4emNYY2padHV2THFR?=
 =?utf-8?B?dGFhVVFJcjJYMlBtUDduOTF0WmtYbFFCbTVLMHB3cFF6MHFKODc0TEhpaTJz?=
 =?utf-8?B?eFBtTXRWc1dsc2NsVDAvdVdEbFhEYzBJSUVaWTlHeE5Vb0NIdWtyakllTWVU?=
 =?utf-8?B?R1c2eTdqTnJreHNwV01nVzdnb0NidEdueXFxcEFvNG5SdkNpZHl4SVZ4SDlj?=
 =?utf-8?B?UG93VlkzWkVzQ2Q5ak9oU3pWZVNzeFdNTGc1Q2kxbWZvV013c3NoMU1rUXVw?=
 =?utf-8?B?dC94ZEk3bk1uemJETzlENXRMOUtjL2JwUFJpZVBhT3IyT2pPdlNvSHppalNI?=
 =?utf-8?B?QnpzWnJvOUJ6cFJLbkdvdTUyRjZuNjg0a0xWV24vdUUrVS81ZmplMHBzNEtY?=
 =?utf-8?B?Um5sdCtRTXZDRWwyV0x5d1MrR21wZUljRFdvM2RFR1R4WUJnTXNadU5Ta2lw?=
 =?utf-8?B?dTNmdk9LOUVNd3J2QkdvS0orOGhHWXo2MCtuU1FRMjNLQjhjSVZpWDF6SDRM?=
 =?utf-8?B?d0FQbDY4L2VwN25CUHN0RjU2bDJoemlid0UvRFZ1WGtCanI5QjM2OEVVNHFm?=
 =?utf-8?B?MjE5SU05a01XclgzdmRPVU1BN2UxcXMzYjlUTlZ0YzJqcU1VdGUzd3VidjN2?=
 =?utf-8?B?aWpZU21HcTc0UUVQZE5NYnZIZjZMcEJIelF1U1VTR3ZGR2pQdTIxcnBjMklw?=
 =?utf-8?B?QnJpQkt3all5M01sVldTSFFoUnBkaDBSSzZzVlltdjhpNWIyNWhqbjgxbkhs?=
 =?utf-8?B?RG9ERk9kVVQ2KytIUmlnT1c4b3Fyc3pHTVlGYVRWTFFxMEN6algzNVcvUW1B?=
 =?utf-8?B?MWRuUmUzc1I1NTVMSFJrQTRlbDZPMDB0NGR4SXN1V2dWdkxKaTMvQT09?=
X-Exchange-RoutingPolicyChecked: V6CNC8Jqz7xFtyFUB5uYcQh4A5P50FG2YfcpZQLblIgqQ6tJAcYjHVQrRMsL+fU8qsQm5Y9Svv3TG6tzaU+b254EqI3auB3uqJ6hIRuKaUyGKAiv4Saej70K8QL+pYOuf3TrNytnc3bxFUTFu7hObGjyLKR07hiAJWPekbHhQJE2dIZuUrT78LaRXd544KN/awpdcH+ifCAqh4gWTAUe1Q2fZtyV7J9SpmIEfdR883p75B4Tm90JsFAomSFPCMnbQ+aaTMx/HabEK2BzTqhUMIJjhl1h1qshmTgttQNVhfSjOTjrrFW0FUWjD70iWiqXCqHZplAqmeALVMuSnmrJ4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 48a831b5-1e72-4be0-e753-08df5697afdd
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:29:20.3471 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qNebc3Bv1c++5Ox1Ip/oR7QKpL4AZwzLpXGcndtIMsIqi1Dlz97Zr/Usz67vOx6wwhCgJi5AHGvwfSkWaOr6ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4556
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/11/2026 0:15, Craig I. Hagan wrote:
> diff --git a/drivers/net/ethernet/intel/e1000e/hw.h b/drivers/net/ethernet/intel/e1000e/hw.h
> index c7ac599e5..efb945590 100644
> --- a/drivers/net/ethernet/intel/e1000e/hw.h
> +++ b/drivers/net/ethernet/intel/e1000e/hw.h
> @@ -604,6 +604,7 @@ struct e1000_mac_info {
>   	bool autoneg;
>   	bool autoneg_failed;
>   	bool get_link_status;
> +	bool dmoff_at_lsc;
>   	bool in_ifs_mode;
>   	bool serdes_has_link;
>   	bool tx_pkt_filtering;
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index c3e944ee4..47a6964fa 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -1785,6 +1785,7 @@ static irqreturn_t e1000_intr_msi(int __always_unused irq, void *data)
>   	/* read ICR disables interrupts using IAM */
>   	if (icr & E1000_ICR_LSC) {
>   		hw->mac.get_link_status = true;
> +		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
>   		/* ICH8 workaround-- Call gig speed drop workaround on cable
>   		 * disconnect (LSC) before accessing any PHY registers
>   		 */
> @@ -1864,6 +1865,7 @@ static irqreturn_t e1000_intr(int __always_unused irq, void *data)
>   
>   	if (icr & E1000_ICR_LSC) {
>   		hw->mac.get_link_status = true;
> +		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
>   		/* ICH8 workaround-- Call gig speed drop workaround on cable
>   		 * disconnect (LSC) before accessing any PHY registers
>   		 */
> @@ -5302,6 +5304,9 @@ static void e1000_watchdog_task(struct work_struct *work)
>   			/* Checking if MAC is in DMoff state*/
>   			if (er32(FWSM) & E1000_ICH_FWSM_FW_VALID) {
>   				pcim_state = er32(STATUS);
> +				/* DMoff may have ended since the LSC */
> +				if (mac->dmoff_at_lsc)
> +					pcim_state |= E1000_STATUS_PCIM_STATE;
>   				while (pcim_state & E1000_STATUS_PCIM_STATE) {
>   					if (tries++ == dmoff_exit_timeout) {
>   						e_dbg("Error in exiting dmoff\n");
> Hi Craig, thank you for this patch.

One thought - if dmoff_at_lsc was set, the watchdog acts on it, but does 
not clear it. It relies on it being rechecked at the next LSC. This is 
OK, as long as that part of the watchdog can be reached only after LSC.

Currently, this looks to be the case, but would it be more prudent to 
clear dmoff_at_lsc inside the watchdog after acting on it? Or is there 
some corner case I am missing here?

--Dima
