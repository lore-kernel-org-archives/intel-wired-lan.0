Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524CD606A31C
	for <intel-wired-lan@archiver.kernel.org>; Sat, 28 Nov 2026 20:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZIMrh2X/;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m707Afgm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F0AA40683;
	Sat, 28 Nov 2026 20:53:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SjhwEGgDxmE; Sat, 28 Nov 2026 20:53:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 35D4D40684
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795899180;
	b=eV2VKWUCjrdBVBDt0V+LSQXEoEGnQst+mx/KLbS5/t6k2IQiwVb7VU1Sebqh34gNv+nx
	 MZ23tVU4Mw+F3eB0q36AEp1kbwJT+3d3WrAu9/SuHAu+2h7tV//b5spuGlJxLncOWqn6g
	 aizY59GnIUoVcUApB7ZZ78L0kItqgIyeUv56tPtBv1ZVOdY2yeqvUbNxiKScXeAD+L3ls
	 oYNbmitwXhiv8uNG1Wp294fZyAL8eLgt/qo9985KzzFtjNw3EPUhPrGyFtltgtb1nF0ku
	 UmZI8yxMIwlfDfHlLPcxjQ2UF0+4e2gkc3+Rbqo0UJcBRqMqoPVDUNo6NTOhkSnblsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795899180;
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
	bh=ZUEzfv0EySQeiBhjDhIxvUdFzf1mfhZSiPX9MSBTyNY=;
	b=eVVJ0ZWUg6IGbI+9gxXxG9mpvEg2/dq4EK59umtaPArywDXv9m1hy6Ql4Gse07VuqrFg
	 PSP961bLjroXBxBDUmWYc1E0xqhdLJM3imKJFL+HZjE/Hq2g8EKo5/7zgxgvaUybA3FRE
	 kkEPnnPLnC+Y25zLFG9UYd5qNxxeU1dazpplFNA4+ZpLYRu3CaD+FAlLdwLUq70D8NUsg
	 2KCCsBmNAA2rgnMvpBopIbDNucJmyoC8hGRJZba+LL1BQOZLRB0F6I0gsWy6ZRMwSSFXZ
	 Fgnyc8p4jbUggcVzIRMcT2UMTq2B5IKt6mdQEGUYT2DzJUqnYxdSfvqzpMfiR+AHzAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m707Afgm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795899180;
	bh=ZUEzfv0EySQeiBhjDhIxvUdFzf1mfhZSiPX9MSBTyNY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZIMrh2X/KOX2z9w6MBjpT8VpFrOAx67iIdz+sCiQ5kEUIvniKnbhI3X3fBz3GgUCq
	 xLdihDEanSsFVXYby8q9t8U6enK3LeDXlsJ8eFqeNV38NPH94uGe3md00okDWUWQvg
	 w5at5hCAUbEp2eRmgCunHoY/y4g5AjaxkricBN47s1wLhubGg9ONkqq4HajhpeNn/V
	 9UHIbetdzYQCpE7F+dzrULajqAVQxkuj9HIzLlY+stEnOLF0lJhJQIQqD3kqUIigcA
	 1zeCAYs+qodGvRk5iVrAfbO8kj4Q2BpecvQByEyC3MYmhmC/+CfnWYLDmPONhpyJCU
	 Z5F0NdCAMswjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35D4D40684;
	Sat, 28 Nov 2026 20:53:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 35A0626D
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:52:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1BC1840684
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:52:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V3LulHXvUUGR for <intel-wired-lan@lists.osuosl.org>;
 Sat, 28 Nov 2026 20:52:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F10A40683
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=moriyax.kadosh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=m707Afgm
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F10A40683
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795899176; x=1827435176;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=5iTvl7Heyu16xFPQHLkPO9BML4wCYNLilHwBEAxc2Ms=;
 b=m707Afgmr0p6T4YgyBFe452z5uOuIh2lfI+wvFqHy7CYBdmBGDs0svK2
 KuJPR/jhXAD7C8YkqZdrZyDWcDCF8CCAWJU9rK5+GKTd9e0Yn73K3NUD7
 SqERpZ2jLr36Ezt3XGvwEcpefRMAD/2QoE9iGNoJ5gNfY3xZ7Sl6DXHRC
 NHI6ymgJuMrq083lvHvS3R0hmU6Dsk765DHNJ6YixcJqvwhwp62LoLETo
 SfwgvHXrZXbXwyJhZO18iEloX4JO7UHkbnU1uHTwBD4IMaqDLCnoknb0z
 hY1tlQfEiSIua5JrCHj5FAvqDgdWakQ/sgTHy8eAyv8pDtlbK57HUF0WQ g==;
X-CSE-ConnectionGUID: kOZHSh3NQ2CUd/xm7pAWUQ==
X-CSE-MsgGUID: D8s9Q4EQSGiwUBx4K9OEbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4777213"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4777213"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 12:52:55 -0800
X-CSE-ConnectionGUID: jTSjTwYgT5CRdOMKzbLE0g==
X-CSE-MsgGUID: /B1kjo5ORIK5zmuIyZSaEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="12625352"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 12:52:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:52:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:52:55 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.26) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:52:54 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by LV2PR11MB422163.namprd11.prod.outlook.com (2603:10b6:408:3a8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Sat, 28 Nov
 2026 20:52:48 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:52:48 +0000
Message-ID: <bb8465b2-bb0c-4436-9590-7f124187a959@intel.com>
Date: Sat, 28 Nov 2026 22:52:42 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] igc: Disable PTM after the last device reset
 on remove
To: Simon Horman <horms@kernel.org>, Li Yifan <yifan2.li@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>, Tony Nguyen
 <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Bjorn Helgaas <helgaas@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 "Mika Westerberg" <mika.westerberg@linux.intel.com>, Vinicius Costa Gomes
 <vinicius.gomes@intel.com>, Dima Ruinskiy <dima.ruinskiy@intel.com>, Li Lili
 <lili.li@intel.com>, Wang Jie <jie.wang@intel.com>
References: <20261110062051.2730678-1-yifan2.li@intel.com>
 <20261118140146.GD860048@horms.kernel.org>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <20261118140146.GD860048@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::10) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|LV2PR11MB422163:EE_
X-MS-Office365-Filtering-Correlation-Id: f7b4a2ac-79e1-4d51-4a3d-08df4d918f3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|4143699003|11063799006|6133799003|5023799004|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: nr/V8p+zXcOVrBxtQgqXcyIkekxuIBeM6xWIEHLgV1NNsfHAg7zjJs/nWVe5ra8lovx8nVBMfdI/qwGcVvjLOlogbNWdV08CgJl3kAR50o5b7FHxtCobVZ7fGP263guMYDAPoxf/kXs8Qj/UIbZ2CPPaHd3C0aVJJwwv2FgEaSeTB3MjOa2P90UF9cbdNXSTznhU3PTsRiGuUNCEMJ7Bg68RYhPHsdhMOvC8I+JOgbM/cYOOWUr90V5J5Tqs11c4fInlCxFd8ZVkJXTPhJZu+cOXV+xUUsiNvPHAYlZpC0OAT4OVaNwCoTilLlMHnBXpXgqNMvqC7txKNgpcQzL5zLRyZCH7uyyOStNubIUpGvFi8Oik0DpfTFcmeHUZKhRHJcfUa3F+71VuaLXieAj5WBlk/wGw7VQDBT7geWbqgKt1l/2gCRNiYFqV6SnfpI10DaA5gSytWygnSWXwJhkTj87xDQ7l6haIbS+/DqhE7/SO1tLeIeLRNW3C4yzyY3jOcL6CcT43f93pgHH0Gu4ON5wrtsQkErX63sv/yXGODMyCvezTOlScpNlYqQtwOx6WH1EjG85Kz9NEaXTR3mglbAPdUlkhUUaJNy52exQRnDoyGcR5iUgyZIKQbP2O51na
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4645.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(5023799004)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UlkvVW5UVVJJWDh3aWNrbzlrNlVSeE9XQ1B0YVBEWHhtR2NGcUJ2OXVhcHR0?=
 =?utf-8?B?ZXRjUVE4LzR3OFR3STlMN0VIdGtQTTdWQXJlU2ZOOTRpQTRzb201ZXBKUVYz?=
 =?utf-8?B?TThCcG9mbDF1czQ2R1JaN3RLNlhyU0VNUFB0M0FsMGRvNWg2UzU1R0ZUVE9Q?=
 =?utf-8?B?Nmk1RjNpVS93VVZ4dHNuUmNEajJleTdnK0ZRVm5WdkdDZm1Zdm9FNFlhdGxq?=
 =?utf-8?B?OGFpVEVFZHJPRG90SHhJWlZLZ3puZnFrcHU1QW8rZlRTcHFnTCthYndRa04y?=
 =?utf-8?B?UTZRRFlrYWhabDRXWHhkOUt4aTI1R1lWZEswTWticzFnSlFBY2xGL3lwZGlD?=
 =?utf-8?B?OEZaL2NRb1BXdGZna3RoWmdlTWJXVm5BcTU3Si94NXRFZ1lpTmxES0pqZEFR?=
 =?utf-8?B?WGpIK2VDTytLN0x4Y0c1L3RWaC8yNFg0bCtuMjZRNnNpc0g4T2VqbGlzMm1V?=
 =?utf-8?B?ZlhqZ1VwLzlIQXVQMEsvRnhPWXZTaDY5NmVWZUkwR2RhakVRUC8xNWgwUSt3?=
 =?utf-8?B?REFDZHhMQjd0OFA0LzE3YWpoODh5KzByMHp4QWVDc3ozNFE5aE94OURvRmZU?=
 =?utf-8?B?WTlVTTBGYXNBNE14dEtsZGtvMXFrcEs4cHZOa1FlQXBkcXY4M2pGSmJUdW5K?=
 =?utf-8?B?UUtLelIycDlCNDJRTTEyOUU5WGlIdXNRT0hibmtiajVvRWRtaEcvb1hKVkRH?=
 =?utf-8?B?OWZOWkU0M29idEpnWFE3VFVlRlp0cTFGNy9NQUlqWW01aUwzS1h2WWoxWlNI?=
 =?utf-8?B?d1ZUQzMzQTl0THNINDhYcnNnWGpNYnF0NU5UVHZUR3FIY25OZlhsQzBnZE5a?=
 =?utf-8?B?ZFJoc3pyd1ZEc0QyOWJsdnp2bTVoUnJwbnRrektIMFJ4N2xxa2swSzZsTkNj?=
 =?utf-8?B?VkJLZjZoQjlLeFltRHc5UEtVQytCMFpsc3R3UzZmMCtQaUNRaDdhc0pNbDZs?=
 =?utf-8?B?UHljcHZ5T3JDTlVXV1FiY0JUcy90dWhzSTI0NHd4N01XNDlzWlhJalRyMWxS?=
 =?utf-8?B?N2xOakk1VlE4R1FneUFFRmFkVHRLb01hWWV1R0JnazNyanBOSnJYcU1vWXh5?=
 =?utf-8?B?NmxsN21taFJPMFgrd1NSMXZFYWpDOWhIdkRZQk5vQURTRFBVYXc1ZU5seFFY?=
 =?utf-8?B?dDNJQnhTS2FDSWZzbHJqTjRzSkhwT0VudGc2RlhpdFF1RklnVjZsajM5RG42?=
 =?utf-8?B?b0NQYmp6YWpxK2ZEckJLazlEM0d4ODF4YmhsM2xpOHlncHhxOEppazRMakVi?=
 =?utf-8?B?Q3phSWQ3QlRSb0d0bDVBMmZmRUtzUVd0cHBLdjF6UlVSU0pwTVV1MmhUZW1r?=
 =?utf-8?B?L2UvWkxLMk9aNFU2cjRnb3Q0Y1ZkcXJXcjFkekQ2dmx1TDJKOGh0N3QzcTNO?=
 =?utf-8?B?UzZLb0NkTG1rUDJ0ZGdBTzdWTzNMM0didlR4TWdBQXFxNW9sbDUvSC9OZlZP?=
 =?utf-8?B?bytRS0ZCejNtcjlZZE1oWkw5QWdNTXhIbDlXeVh6dmZvZ0FnYUdNeDlnUklE?=
 =?utf-8?B?QytmSFJBMTg2Wmw5TThSVWVkNEhsT0ZtQ2ZjczN6OHJpMCtqUStkaThpUzlP?=
 =?utf-8?B?V2orM0hnWGQ3OEdtZkNBcFhEckpuVGszTXkzWjlpbFR0dmNpbzBtWGJ2Mzl5?=
 =?utf-8?B?eG15SEluc3ZobHdSOEV0azBhUTl3clpxUklaSXFFS0RnUlJObHdOUGNtMGVV?=
 =?utf-8?B?dlFXSCszTTNIMDFoOE9WbWhjVmZURDFQZnJaUk1CZkluOHBlaDRhTWV5ejBT?=
 =?utf-8?B?QlFia3MzcCtTdFp6bmtNSERlcFV4TzJydW1wS0E4cFFWc3FOUzVJUFZNb1l4?=
 =?utf-8?B?QnNrU0JJcmZONXN2YUgxdldRR21uVnNyM2pTY2xNd1FYbGFSbzUzWFpNUDJk?=
 =?utf-8?B?Q0RneG1BUU9hTkl6ZXowWHpFRjE5MkRmSldRT05Gb0JtcHozOEdzTEU5ZnJ6?=
 =?utf-8?B?MWg5UENkVk53SnZrNTl6UERJbTl1K1d4SXdnY3hOK0c4R3JZdno1V2N5UTVx?=
 =?utf-8?B?RmhrNmo2aHJGSm0veVZoK2h2QkFkRGl0dkZ5bTV2aXY3YitCWm1qd21hbUVB?=
 =?utf-8?B?T2dHaXFxNE8zSk02TWpSWkJTV2Q0ZXZ5QmlwQlVkSEFWTHRPalN5bUViaWJM?=
 =?utf-8?B?TVFTWFB0WVpxQ0JIcjM0MGlCR3RDenlsakdyVmNFcllhMnlSVk9QQXdZU2Rt?=
 =?utf-8?B?aitJQTNGWmlqejV3NEZIck1TVnpzUHhFSUdDRWlvQ0cvTDArbnYzcktHSC9p?=
 =?utf-8?B?RkFsMzdHMlV0YXZDbGJUUU9RK1g1ZU5LMC9Jd2hEVU9vejk3VXdqNnA3YUVP?=
 =?utf-8?B?WDcvdkwyd3NNQUkvdXNXSVZoSDBUV0N5dmthVXBIZjltTU9JeDNCZz09?=
X-Exchange-RoutingPolicyChecked: aYCjbUA6gu1c6vuhCvgMWqk1O61nR1t6dVn/gf+//UB4BImpw5lK5lsA02KjwtvPiOpCjmYEcVe/+rLBnE8tmyGF2lQYTZ56mnxZUscpv2ADIGZsH95j8waFxEePCwFmJiIl+unTTgng4msSlCTibcniQtWsaXy08TlAKJc6+kJc+PIk7ZJWXlt5aMKx9QbDRr09+O2OzhgoJkZV8sHT7tTArtWWZNOTeCkHUYDuMc/XuQNtJpnzX+EOE6+O7RiXBtRz4bhKFZcncmQZ1YzRgsqdW9ict7E5E94Iu/m7j58R0ifn8JXNKEJdbaqNLdnna7ApR/NdjWpiuP4oUSUyYg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f7b4a2ac-79e1-4d51-4a3d-08df4d918f3d
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:52:47.9539 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CU3+aGhMauMMq5/WO+Ml88zGvtgWvQYSwQnxgcITqAalx5ruPUFXrbf6tiF1P2Y93fWKVwU7rkGMIB5J1ZY2K3B07QXmlb2AEmCtjvsNR8U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB422163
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18/11/2026 16:01, Simon Horman wrote:
> On Tue, Nov 10, 2026 at 02:20:51PM +0800, Li Yifan wrote:
>> After a PTM dialog, I225/I226 can send a PTM Request at the next device
>> reset through the RST bit of the device-specific CTRL register
>> (CTRL.RST). The device sends it even when the PTM Enable bit in its PTM
>> Capability is clear. This is a hardware defect: a PTM Requester is
>> permitted to request PTM Master Time only when PTM is enabled (PCIe
>> r7.1 sec 6.21.3.1). The EN bit of the device-specific PTM_CTRL register
>> is also clear at that time, so the driver has no control that stops
>> the request.
>>
>> The request is harmless while the upstream port has PTM enabled. Since
>> commit e1092d5e15e6 ("PCI/PTM: Do not enable PTM automatically for Root
>> and Switch Upstream Ports"), pci_disable_ptm() also disables PTM on the
>> upstream port when the last user goes away. igc_remove() calls
>> pci_disable_ptm() before unregister_netdev(). If the interface is up,
>> unregister_netdev() then resets the device through igc_close() ->
>> igc_down() -> igc_reset(). The upstream port now handles the PTM
>> Request as an Unsupported Request, as the spec requires (sec 6.21.3).
>> On an Intel Nova Lake-S system with an I226-LM, this triggers DPC on
>> "modprobe -r igc". Recovery fails because the driver is unbinding, and
>> the next probe fails:
>>
>>    pcieport 0000:80:1d.0: DPC: containment event, status:0x1f01: unmasked uncorrectable error detected
>>    pcieport 0000:80:1d.0:    [20] UnsupReq               (First)
>>    pcieport 0000:80:1d.0: AER:   TLP Header: 0x34000000 0x81000052 0x00000000 0x00000000
>>
>> Message code 0x52 in the TLP header is a PTM Request from 81:00.0.
>>
>> Call pci_disable_ptm() after the last reset of the device, so that the
>> upstream port still has PTM enabled and responds to the request. If the
>> interface is down, unregister_netdev() does not reset the device, so
>> reset it explicitly. Skip this reset if error recovery is in progress
>> or has failed, as igc_down() does before igc_reset().
>>
>> Tests on an I226-LM show that this reset also clears the state: the
>> device sends the request only at the first CTRL.RST after a PTM dialog,
>> so a later reset sends nothing unless a new dialog runs.
>>
>> No new dialog runs after this reset. The PCIe spec makes the mechanism
>> that starts a PTM dialog implementation specific (sec 6.21.3.1), so a
>> device can start dialogs at any time while PTM is enabled. I225/I226
>> start a dialog only when PTM_CTRL.EN is set and the driver sets the
>> TRIG bit in PTM_CTRL (the "PTM trigger mode" in commit 8e404ad95d2c
>> ("igc: fix PTM cycle trigger logic")), or in an automatic cycle mode
>> that igc does not use. The request at CTRL.RST is the only exception
>> that we know of. igc sets EN and TRIG only in the PTP code, and
>> igc_ptp_stop() runs before the reset:
>>
>>    - igc_ptp_suspend() -> igc_ptm_stop() clears PTM_CTRL.EN.
>>    - ptp_clock_unregister() removes the PHC and waits for the
>>      igc_ptp_getcrosststamp() calls in progress, so no new TRIG comes.
>>    - IGC_PTP_ENABLED is cleared, so igc_ptp_reset() returns early in the
>>      reset path and does not set EN or TRIG again.
>>
>> pci_clear_master() stays where it is, so PTM Enable is now cleared
>> after bus mastering is disabled. This keeps what commit c080fe262f9e
>> ("igc: Fix possible system crash when loading module") needs: the
>> device starts no PTM dialog while bus mastering is disabled, because
>> PTM_CTRL.EN is already clear.
>>
>> Fixes: e1092d5e15e6 ("PCI/PTM: Do not enable PTM automatically for Root and Switch Upstream Ports")
>> Suggested-by: Mika Westerberg <mika.westerberg@linux.intel.com>
>> Co-developed-by: Li Lili <lili.li@intel.com>
>> Signed-off-by: Li Lili <lili.li@intel.com>
>> Signed-off-by: Li Yifan <yifan2.li@intel.com>
>> Tested-by: Wang Jie <jie.wang@intel.com>
>> ---
>> v2:
>> - Call CTRL the device-specific CTRL register. Describe the defect as a
>>    PTM Request with PTM Enable clear, and remove Bus Master Enable from
>>    the description of the defect (Bjorn).
>> - Leave pci_clear_master() where it is and move only pci_disable_ptm()
>>    (Bjorn). Retested this order on the I226-LM (v7.2.7 with the same
>>    change): reload x20 with the
>>    interface up; unload with the interface down or never up, then a
>>    manual CTRL.RST (no PTM Request); S3 and s2idle; unbind/bind;
>>    remove/rescan; runtime suspend; reload in parallel with S3 for 10
>>    minutes. No DPC.
>> - Explain why no new PTM dialog starts after the reset, and that
>>    starting dialogs only on TRIG is device-specific (Bjorn).
>> - Add PCIe r7.1 references for the defect, the Unsupported Request at
>>    the upstream port, and the dialog trigger.
>> - Keep only the pci_channel_offline() check before the reset (Bjorn).
>> - Drop the pcie_ptm_enabled() check before pci_disable_ptm(). The PCI
>>    core fix [1] (applied to pci/ptm for v7.5) handles a failed
>>    pci_enable_ptm() for all drivers. Without [1], this is the same as
>>    the current code, which also calls pci_disable_ptm() without a check.
>> - No erratum covers the PTM Request at CTRL.RST yet. I reported it to
>>    the I225/I226 hardware team and waiting update now. I
>>
>> [1] https://lore.kernel.org/r/20261104121457.2108515-1-yifan2.li@intel.com
>>
>> v1: https://lore.kernel.org/r/20261031021928.1714612-1-yifan2.li@intel.com
> 
> Reviewed-by: Simon Horman <horms@kernel.org>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
