Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7074606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 12:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VzEZ/1EO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S/uHryTU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E3CE6071B;
	Thu, 31 Dec 2026 12:49:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tmN6jLKRGMnz; Thu, 31 Dec 2026 12:49:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C51BD60726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798721346;
	b=gysaU4PIyXTBWaW7AITqCRGssAQ2G4XiK4M7atzim9WbW+TV/siRPIofb17WKlsl1EC4
	 WgWuAoUrM7ePcoOfDczznEzgxpkB7iH8Fc0pZD0gunpAvEldXILRYK0VBgr58qZ5+mkZF
	 uv4esiYvtLi1CkspZ8fcr0BjOMmJlenCWzGWrAl2pRrF1OUeM1HcSIQwhR2ODOS/7uCNc
	 aC/wZqYucIPBO4yBCtk1GujpjaPg/SQv96PpW7+9VvVU50U1nV2Te5onQ5TXhO4PWE6El
	 CFlCcUxESqbXco2vKbHdgRQWo9ZmyfCpr7dJlvvG7MflGSz0JUBOW4vtdL7d6QXgrBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798721346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=tGr1ZoqrJclFZYV7tV7e2w4vItDGiMm8axlAYXvKLFs=;
	b=L1hE4hecDf7Hi+qwBzpkhwoeUUYIA+NudSu4nZLEa5q/alG2f4GxayxY6dWJ7Zf5i72l
	 7ANxddqAE9bT4zgH2MjBk0rCc+I/WM4haafIZrqWGzFcrKF/yo1UfMi23G7lc2XKrzyEO
	 Ar8Jxm+FzA3ofgeC55+HbEijQW85A7EjSPQXR2N+QnDDSWNKKdm3O32FpcvBM9f4QYAiz
	 Ls5Anxt8g/5wNyQvJrw+RLJ8VFT0VLfqnBCST/o8/oCazpwS2ihd4JPTAke2BYQxR1SX8
	 UMPeL2oqqFeV1w1KyMmtfJtn0DUQpPya4k2XK/uoo9CUatTcQuspDHailUhR3MhosxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798721346;
	bh=tGr1ZoqrJclFZYV7tV7e2w4vItDGiMm8axlAYXvKLFs=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VzEZ/1EOPDSliPFgvDeNa5qjU/wfKyqqjaR6Nfm+ImyEdHtc9LF/Ab14m9sPq9wL/
	 EFj2DP3GsHiq/ZoC/5AWVcg0YBImm6DB1GS/7EDunx7MMi9MpSQ37LhTXuzefu+CZz
	 yIw7cFXOnXXBFeuuyPyX5WjScT3TcIQiJODZyMpvMMvjWHoUHurzm+fdq2v68anvpg
	 QFOJnJJtTmkZaqzff7djX9JUGByb2vmiVgIMqLVz6gXfA/m3RzB6gM6PIr9ps/joli
	 u+oHGcB2W6USh+l+JLXzCm7CUe71svafJTc+2J07iJ58F+lB1AWfyxD/HtZ5D2h70F
	 V1L2HpVda1BwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C51BD60726;
	Thu, 31 Dec 2026 12:49:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 394E5E2E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:49:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F89440074
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:49:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PdDLAR4XCoiS for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 12:49:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A8E1040048
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=michalx.cohen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=S/uHryTU
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A8E1040048
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 12:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798721343; x=1830257343;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=tGr1ZoqrJclFZYV7tV7e2w4vItDGiMm8axlAYXvKLFs=;
 b=S/uHryTUdxydHXpqFgo19lK6X6ymtqAZttUDO0LNGow9299k28tYQiAV
 1Xdr2mHgXxRKuWq1OyQ+SFxxNzZ26T1y+O0AJI9Ty6V3N+o3iKseZq/Fv
 zvlHu6v0d9K787Ang5bvv/O6m3txDdbCyVMQYdUWt0G194DQOO7HonneG
 0Io8vRIp/XHGZ7sC+AMSr/wp7h19dWXW1nBKDSYCp4AXM3cKF8G+Lkjje
 QWi6WRqkuJ8YyeKrpDNLw+imAsHwKLrDS6Fo4j+jb/j/Xmt639ZoGJnmn
 qIoaGv6e4sl8I1zjMbUZ1fyXCSl5c+g7TerJP285JlhNhjlac/ISvbU3u A==;
X-CSE-ConnectionGUID: Hk5wk2PCSLeCNUHNRxxM8w==
X-CSE-MsgGUID: EBO4QQWQQD+ogpqqiYVGwA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7482928"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7482928"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:49:02 -0800
X-CSE-ConnectionGUID: U7lxPOc8TByjCLyNqA8/pA==
X-CSE-MsgGUID: w0aBsF4DQX2roaq7kJrzAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="17699582"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 04:49:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:49:02 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 04:49:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:49:01 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by DSM1PF21183B112.namprd11.prod.outlook.com (2603:10b6:f:fc02::145) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 12:48:53 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:48:53 +0000
Message-ID: <a751d22b-7edc-414b-8bfb-1848f1bbad72@intel.com>
Date: Thu, 31 Dec 2026 14:48:48 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: Add additional systems to disable K1 list
To: Dima Ruinskiy <dima.ruinskiy@intel.com>, <intel-wired-lan@lists.osuosl.org>
CC: <anthony.l.nguyen@intel.com>, Christoph Groth <christoph@grothesque.org>, 
 ghrafn <ghrafn@proton.me>
References: <20261012214113.69770-1-dima.ruinskiy@intel.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <20261012214113.69770-1-dima.ruinskiy@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|DSM1PF21183B112:EE_
X-MS-Office365-Filtering-Correlation-Id: 792fd36d-f073-4d7b-1866-08df673c6cd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|261223233116899003|376014|1800799024|366016|11063799006|10067099003|56012099006|261009223027099003|4133799003|22082099003|18002099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: YSqm6QXC1SsVR5XDmXGW6ucRcBO9TdLG3KBPdlXe8emDVlSVck7IUJp4nrXBE+tQGZBdogI3XYGP+Ox61FpFxmqrCUr8AOLxURrSjlHAhqsr6W5afED2XA5a6Tifg9WDkJtwTKvsG2CE3rgnOIXmaMuMbgjAysQCkzXzyJOppXUPD7t9Ty5vDxbJUh9lXHL4XgJZQbEV3i4MiLh5QH53yjkZ7/pilYjykKv0kQn4NleARAvP11/ZgMo/ivLvsmLIn1679QCUrTOt87iipzKbskyW0YLU6ntKSsV+12zVn6I1PeN8m6ba+H126xd3kK6Yvz29vl9MHJuBBzr7DB0EiVsmNy9F/neKp8dJ3+euvbeG9wbV6OBw+w1l94+XeWmyQyVbqZwuIWE7DbNqZHgHG9uNWNH6elrxQJV0LcSyJZNHZS9L2f9/z5Wvt39sNK+bhvBYelOQWeTRaftUcXVYF9Ygy+TYeYsY8GDuxrSHLv/Xmdn/1Fs9K2vDUtaIHXZzqan31/Zg2El4hTZbTEvQ1+Ya24R88ZpTFuzJbR+hK5RZ8Rvhcn0vXEXOtCpNjbT1z4ksicgHqdSnyUwmK9Lv+gwDl5LEqFBMmND2MZuaXWte1D4QA/e8eMdv1F7TxVDT
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5520.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(261223233116899003)(376014)(1800799024)(366016)(11063799006)(10067099003)(56012099006)(261009223027099003)(4133799003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZzJITGtOMmxXZzQ4em1xV1JLNk9uSnRMcjhqNnF1bCtZYjlFQUprR3A4M0ZD?=
 =?utf-8?B?dks2eDJ1eHAvYS8zaitjV2J6UUNkcmtLbkVDY09rcTVXYmxzWVRyYURpVGp2?=
 =?utf-8?B?NUNzMmdac2Yxeko4MUxUMGtHZm5WUUJvbXlrNllOTlVJNWtrTkF1ZHU2NnR3?=
 =?utf-8?B?VXFBL3lLUm5DellzaWVHandwVXdJVmZ4Q29qKzlSZVhudkdtVWZndW1hT3E0?=
 =?utf-8?B?bEJWY05Nai9TQjhmSEFBNlpTc3pSd2E4TUN1L29IaVRQWTY2NzZEQWxpMlN4?=
 =?utf-8?B?bk00SnBhVVBKUUdkak8vd2lNYjZldkpuakZUS3g5SHYrNkUvTFh6MnBveTRM?=
 =?utf-8?B?RzdYQUt0cGwzK2dxeHRZRzN5L21ETldKNkV3ai8yMkI1bG9Jd2EzcTBRQ3c5?=
 =?utf-8?B?UUVZRVA5dndmVExNaGcweEw0THV1RGx1R2FjRU03UGRub1Z6OWNyc0RxZXow?=
 =?utf-8?B?MHRvcFhEWEgrNTFRZnM1QVY3K3U0d0t1RnYyMXc5THpDeVl5SlNJcWNwb0I3?=
 =?utf-8?B?MUtrV1daNzBubi9vSUs0MVR3OG94bmdjTGplYi9MdG5SdTN5RFJ6R1lhdnQ4?=
 =?utf-8?B?RVV6ZDVyMTV5M0lVNkFqK0VUU1p5Zlc0TFdxYzlqeFN4ek9Dc1p4aVUyK3k5?=
 =?utf-8?B?VlhISCtabDd2dzFXQ0lpNWJIbitVS0ZYT0gxWm5hd1FQbnZtNHAwL0gzUlMx?=
 =?utf-8?B?L1RCakx3aFM1b1c3elRBaHBKN2tmcy9hYkF4MTJPRkVJTjZFZllGd2hKelhx?=
 =?utf-8?B?dmExV0NJZVZrcnRQdmdwa0grc3BaWnZBc3pSYWVZakVYL3kwMjRUcUxrYnFj?=
 =?utf-8?B?UUduMGxVaHBrSXAvd1VTYWcxUGNoZWx0dWVFSUt5a2JBUmc1dTR1Wm52Q1lT?=
 =?utf-8?B?Z0t5cldaUzdIRUpWV3B4dmVEb2hYdWhEVFIvWktYVUUwN0JPemx4RTZDQWF3?=
 =?utf-8?B?UlhsZDhoQ0RRYUZoNzlFdlg3eGFDZHdKTGpwdFlEc3hRdkNFM3g2T3lYZlJR?=
 =?utf-8?B?S0Y1VWJqTWszODFqb0RVc2REZkcySHEyUXJsRUVGL0dwYjZGNktTdHBIRG1J?=
 =?utf-8?B?UnJTSFZ1ZGZKaUZZc1VvTDVnSFNSM3JtbUJNby9QN0hQekE0dUlsL2tHemRs?=
 =?utf-8?B?V3kxamV1UWppTWdxOEx4WWRuRklRRXQvRStKNURYaDZvYWRTWG9Qb1dKbngx?=
 =?utf-8?B?b3hxRVQxN3ZKQTZ4RHpSNUJwa1NIc0Z1WDI1TzVIaTB5dUsydEpnZ2RYUXEz?=
 =?utf-8?B?djNYSFpZZXkybjlwQTVSVnJtVGovSGtIckJOWDYvTTJWcjZ5RkdOMDk3d2xn?=
 =?utf-8?B?UTgwMk1xSWp5cmZYdk53dmZXRWRCY2tpMnV2L2JXUkdYZXIzMmJTaWdkamFQ?=
 =?utf-8?B?QU1nbjZ6ZXRFQytsT25tZkY0ejQzT3ExZzFTWHMzZUZnQyt4TFJGY2RsUTA2?=
 =?utf-8?B?cGlkampRVlZpMFZvVDBwMTEyUjdoc2pacVRDenNLc0VKWExVVE4xWVZaQ3Mx?=
 =?utf-8?B?N3N5MC9HeUVqVldFQmhvQzBrc0Y5MEhHWk85Z2o2VDd5SEo3Ty9GRXpiREJU?=
 =?utf-8?B?UDdGU3ZiYVFhd0VIYWk5TEljaG1BbTB4REk0YllzN0JJR2U0SlBTNHFVN3c3?=
 =?utf-8?B?UklNdVg0NXQ1cEVjcTFCMFVIaFRkWjVXQnNRZkJPV3gvZk9UQmR5bDQ3T0V4?=
 =?utf-8?B?Zlp3QmJqbVFWS0VPVUZTa3FIbUtuK0FSZ25sMzBGc2JuVi9NMTN1b1BTTkJ2?=
 =?utf-8?B?OUdNMTZXQ0Z0enQ2c2phQ2VyVVUzZXliQTA4ZlkxMit4K2VxdzM3OFBJOVhZ?=
 =?utf-8?B?eWxnaWtIcExLN3JSeGZoc1ozV0pGNXprZzA5bHJ1MmdoeEtuRy9YTFBzUkZG?=
 =?utf-8?B?QzE4R043TVpTWVFRZlNGYVhYOGI3anEyeFdGUXhWZDZJUkZCaW05WWhZNXF1?=
 =?utf-8?B?TEVYYWlyd25VUmdOeTROWUhBRTBUSndTUjNGbGpDUnRLZGRsa0ZveGNCWG43?=
 =?utf-8?B?UjJqUCtha0hnZDN5cmZ5Lys1cnpUSE9zNXJ3OEZzSnZQZi9kMFl2SXNUQXJ6?=
 =?utf-8?B?b2V5bndCOVJYUnhRaDYyUzVkVUJYeVBEVGQ5SklXd1RheWNQOEpib3pqekdE?=
 =?utf-8?B?bWpsMXpqVlNkTkJNbmVld1dqTFFtN3RnbmZIV0MrYkorOWxseGRucDhSbHJO?=
 =?utf-8?B?TEVkcnU2KzdiVXh4SnJyRlZJSlAzWEpOSDN0TnJXYklYUTJreW8rZHo0cHFM?=
 =?utf-8?B?YzJyMnorUy9pNy9CeStXaEtrRmV2cjhzSHVYVkRPVUZuNlRSc0RkWkkzbS9s?=
 =?utf-8?B?aVJCRUtML2lxMGcxVzRrZkdINGdkbnRKb3Y5cHlCMm5hM25ZR0c1QT09?=
X-Exchange-RoutingPolicyChecked: G2R6jOAXcMumckopeb4XZ/PWuVcWARwHMG16a0oklhKbeb+FzkIfXlJ8sLB6e2AvkoQzysch/DnBIpwzYX2H2S+YAAHnSPRTgu/xvzUXIioAB2SPqRUlWyT8gFiJEMz5o059YXs/eCEO57ixHYbuiW60+AObj1q2TALiSwKk7FzhV2ycD7AsADffkMMoVLb09hvysG94nviMhhy9UhWIM2cjC7K5k4hxBytfT7Vwcyg1Wr6pW+7OtRBXRbY9yRxvCOobF5Zv2/K2GHg9Dtw6Y8RD7kSyKrWWyN4Urp7L7yLiveblNPnGwImSRZW1xLg+VxqX6UyHG1+0cWLkOv4xeg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 792fd36d-f073-4d7b-1866-08df673c6cd4
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:48:53.4040 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tJyfVGCW2qFxMcr/XpcsR2RQ+Wg/1mydalD4awNPxKBdXp+XpS1cjpLWAiH8MrPuf0lSPvfJEALSCGGcicvoFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSM1PF21183B112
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 13/10/2026 0:41, Dima Ruinskiy wrote:
> On some Lenovo laptops performance issues were reported with K1 enabled.
> Add them to the list of systems where K1 is disabled by default.
> 
> Cc: stable@vger.kernel.org
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
> Reported-by: Christoph Groth <christoph@grothesque.org>
> Link: https://lore.kernel.org/intel-wired-lan/87v77ial45.fsf@grothesque.org/
> Reported-by: ghrafn <ghrafn@proton.me>
> Link: https://lore.kernel.org/intel-wired-lan/_kB6DUeC6oOmJnK0FobVVJHADewewO3wzeFw_GrempgMu6s5CUwHpkT16Bwn8tXRq0k_CN4b2NY6API37M6mVciEpH6DKbTqK7f13KMpmgI=@proton.me/
> Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
Tested-by: Michal Cohen <michalx.cohen@intel.com>
