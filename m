Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A8606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 13:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ouHCBep4;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=F7ncVkxt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CE3680E27;
	Fri, 25 Dec 2026 13:45:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id meK0dCVBqOJO; Fri, 25 Dec 2026 13:45:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9477480DBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206319;
	b=d5jdB/SR9Yhzx0Gvnwf2OZe2bQt7YYyH6vAky56/D36Du/JZTmjy5ljPO9wiqdL5DhAf
	 0UMplDqnlfzgyd7aDSRrp+Wv5nd3rd1HBG22tvEAH3oSy052as3B2giTlZlXIPtYIjQLj
	 GOFjLO2if9ZjGuay/BDdoXOxTNBqp5cI4IzPAV1i9rmXPR9cXurBd74gHY92cF4Y0+frj
	 zSR+ra6uZqtm/pmJxjpc1b5MzoNlbW668uY0Zd+MQasgLgHsi/jy4nEK62nxinFqsy/Jc
	 /T/IdBxK9DiDErzVgi1MKqpYSaRtM+83GwM0Io6g/MMr7IsqPNVBLGt/cYHTYkABu7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Content-Type:Message-ID:Date:
	 User-Agent:To:References:Subject:Content-Language:Cc:From:In-Reply-To:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HWexbGzqxsJAcM4X+RpupJ2XXJ2DhVeNeb13JwOfVcc=;
	b=W3NhFmNeXF1/ebMPkW4RqspiU3u/qlmgC05MG2DGuvQc+3qUN0QXRdoOIz+730K4gRAr
	 XX3q1HpvyfeTu5BOrvbILOG5R5dA+FUDtqGE/IyU747Q1CkEg2xwbk8WEFZXssj2TcQPA
	 7c/douZgyPvtaZLp+hPTuKbpOazmI0BYSLu0s490SldlNqboqvv86HeuwpgHEJo4JTKN8
	 5iWfW53g7ppVKWIOctUmJ6rYXlXV0gSCfIzlGdyVEBFywvij66AQ2UMqHV+tjqno9+UUN
	 gNAKYw68o9AxPA++PW/iv4Utpt7rcOFl71CQUMCJYpnDjC0x/I5T/dHclB5lqSDAxtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798206319;
	bh=HWexbGzqxsJAcM4X+RpupJ2XXJ2DhVeNeb13JwOfVcc=;
	h=Date:To:References:Subject:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ouHCBep4n4Gc7tHg6krPllABRoEKEkZ9dIxbbhj3FdLtii4CmN6+xTzVcJ6HFsnlI
	 AVM0vF6wo/4ZDnqwl3E1oS9XAFoWrKPTmfaz0wMFQylL+P746jlA4ks32hHUnTm1ha
	 Z1VdXpGd/todZh4OYp/GtedHXZHPRAtuUS4m3BUlD4kRLQbpsZJWI0gO5Zq5qgMA5H
	 +0iQqrd+30/YwQTexr50FiJAec+C26LTHGZMc1fjug3wPTeg4K9/6+27nddBOE7h+M
	 VUkOAWzMo2AD077M+iplC1WzQV8u6I/ADAddYeUcyEGumTbqdCygPb9ALw+zieHpgO
	 y3wnKGszPN/Bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9477480DBC;
	Fri, 25 Dec 2026 13:45:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDC4A22B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 15:10:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3445403FB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 15:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ews3OC9VSs6N for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 15:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B43BF403E7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.103.2.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.103.2.19;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=andy.staples@live.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256
 header.s=selector1 header.b=F7ncVkxt
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazolkn19010019.outbound.protection.outlook.com [52.103.2.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B43BF403E7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 15:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HWexbGzqxsJAcM4X+RpupJ2XXJ2DhVeNeb13JwOfVcc=;
 b=F7ncVkxtRh3rv6EjSbpfrdR9V1/A6tYVqACppQBFwh6EojKiy+q+iQENgP/9RMYnbxlCb9j2Ng536kjRMUGrM5OdUUQ1RUV4UZRe7Z/PvRtuhn8C1JtH8Dhj+sL3axR5FTaDGMV8J7Dx9ui5P0eNR8V9I7+rScUKuAyxK6AMAaEYPxcyQ/nnyTrttIyC9Q7VBXuj7qeh+l7XVCpYVCmpb7uqZHkV9d1uxBGL07bpQ5jQliKs0+z0rG1x4fOCbPPAXiKPLHaLvTUV4OMHpccobDJMj8CsQFYJRo18BGboxjogcXe+e9lLYDgaPwqy39dnY93Gfn0eH4tIpwphEtJF2Q==
Received: from CO6PR05MB7793.namprd05.prod.outlook.com (2603:10b6:5:34d::13)
 by BY1PR05MB10704.namprd05.prod.outlook.com (2603:10b6:a03:5aa::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 15:10:24 +0000
Received: from CO6PR05MB7793.namprd05.prod.outlook.com
 ([fe80::3c9d:2651:add6:c829]) by CO6PR05MB7793.namprd05.prod.outlook.com
 ([fe80::3c9d:2651:add6:c829%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 15:10:24 +0000
Content-Type: multipart/mixed; boundary="------------05ExDKn0lKzDFmCgUVWfzjED"
Message-ID: <CO6PR05MB7793741617B23C2386AE0D54F326A@CO6PR05MB7793.namprd05.prod.outlook.com>
Date: Thu, 24 Dec 2026 08:10:22 -0700
User-Agent: Mozilla Thunderbird
To: dev@mser.at, dima.ruinskiy@intel.com
References: <179248925768.53035.1880576110074374844@mser.at>
Subject: Re: igc: I226-V does not wake from S5, PHPM D3 link-disable bits
 never cleared
Content-Language: en-US
Cc: intel-wired-lan@lists.osuosl.org
From: Andy Staples <andy.staples@live.com>
In-Reply-To: <179248925768.53035.1880576110074374844@mser.at>
X-ClientProxiedBy: CY5P221CA0191.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:930:4::36) To CO6PR05MB7793.namprd05.prod.outlook.com
 (2603:10b6:5:34d::13)
X-Microsoft-Original-Message-ID: <78f40e84-6c3f-4973-8d3c-f64deb769ffe@live.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO6PR05MB7793:EE_|BY1PR05MB10704:EE_
X-MS-Office365-Filtering-Correlation-Id: cfc7c430-577e-48c8-a7c4-08df61d008ce
X-MS-Exchange-SLBlob-MailProps: znQPCv1HvwUXBahuwteIkQeW30lJPuxO2lls9a3gEfCY036GhqRXilTcP6Gynj7zjxSu7fdjaQ/LDMAgDpgIYDbqMqaVsIyZ6zYb5+8AzKJViXProyV2G1UT7Ff6jAagqwC+e00BgzkEADVVzSw6I+t1NI3uehrja9kEwwUNhvfoIzwoMMlbJjPOr+yRdiOBDZa4kebgxaEC950cuIkQ/LbEYlrPrrM0JAwqiJzusoCgAzbURobVOh+GDBR6biK+z39CrjkPvJLTSYARLrpEQ02hL2lgZ0VyWJIpojicBpDQvAPwVBCRn6VYf0Fr0EiaegLF40l+0CUt3mQqxcGc+1POf1sxiiINGWv/pjBPmARTZFx8eiSBaJWnglnLwnIiG9iIGCMX3a5UN0yGN3UdaPWh8v9Yd29nt5vngIb+eewPqVoFRZIvHj9YdVAIzC1t3u1SlT4LD+WZcgbU3fBlbZCgFA8tInh/cCD9SbSc30t9E4CkKYcU8JlOa7kpOu1JtfO3dAbTmTvGxxW223KtV0TG8IaDn+f+9bb2txBV5iwTykireBYtEcNmxmCeO1YTD0LfKUnXpy2lwSfwodd1kFQLKk0JsbViYZG2Az3dfrM8jxCXOG8+OYuykilJUoMcRKQr0qG7zdfHLdKnZHW/73maN4bJD6TTkBUZJvxEZSReceJ0OCY+gZIROOa5FsLyawbp2SqDLjj9ZEBOgIEsZehhRSh5P+opibTgMEUrDlrz/jmivl140Ki8uGXXHpXZWwjrqC2ktPI=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|39105399006|19110799012|8060799015|20031999006|24071999003|25010399006|4140399003|23021999003|25031999004|37011999003|5072599009|261223233016899003|12121999013|6092099016|15080799012|24021099003|40105399003|20055399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?aXlxSTYrZFZ3c04wbXowVkJ2akdBWXNOLzFrVnZ3dWg3MkhsKzE5OWhpTXJ3?=
 =?utf-8?B?ZVA2V0tvNll5U3ptUmdIUmxDU2NDS1gwbDhCSjJBdm5hTWtDTXBGMnYyNkNV?=
 =?utf-8?B?c2Z6V1JFVUFkdVREVHdwU2JOVGlWZFFIUFRjOGFDeFN6dDUzRUtyMFExSEhr?=
 =?utf-8?B?UWxxelBMTGtqRHBvdnpZNzZKS0xaY2R0VjMwR1VKZ3ZEMXFVSm5zSkRySnp0?=
 =?utf-8?B?UWsxQ0xHK0ROWHpzWG9SalR6dEw2NVpYdTNtVWE5Y0E5RFJZU2pjc3luNk9i?=
 =?utf-8?B?NHQyc1BPMTYzaitqTktxcWhEeW1nU24vWjU2TnV1TFp5b3FOU1ZhU1Qvejdx?=
 =?utf-8?B?SGhXbmc0Rlh2KzhCYkVFY2JqRXV1ZWFvR0dXNkY1cktwcjFwNG5FZzV0alhU?=
 =?utf-8?B?bjFOTnhKTEtQWHkwVTQvK1JUeWhkV3Rkb2o4TUhxQ2EyQnZnL1MvVU1qN0hw?=
 =?utf-8?B?VUwzbGt1MVNIRU1tMDNrKzVZaHh5dzg2UFcveVhmNUQweGQza0FsbjI1Z1hV?=
 =?utf-8?B?SERjM2ljV245Q3hlYW1BQU1rbVc0NXNyZnNra0JHS2MyYVR1M0Y1R2pOMXNo?=
 =?utf-8?B?dnViU3FJUzBRd2ZvdERza1pBRC9UbkZ6N3ZyREhOOVBxU0Z4QWhtK2YvRmlB?=
 =?utf-8?B?c09pallnbjdyR0lmV0ZPMkVkYXVmbitQM1Z0QVo5UFNoa1E5WkRzbU00bXZV?=
 =?utf-8?B?TTRJWW1iTUxlZnZBTXVjMWtES05oN2trSm1PRUdoZUVpaThWd0VDbXpqd3Zx?=
 =?utf-8?B?RERQcGtrUk5SVlBhOGFxc2UvcEpMbmNVU28wcXpGY0hnZ0VqalVjRzNSMUg1?=
 =?utf-8?B?WWdqUmFMY2RwK1EybTFJTUpWQk4zV2thMm9lTEhiVzNQNVVPcnlPVDVEK1dz?=
 =?utf-8?B?czBDNTJFMXNFRklkK1JQTzJsYUdGNXNtZ1k0S0xXcTh0OWppOUREblF0ZXBq?=
 =?utf-8?B?a3pBVHM1TUQ1alRIOTNsYjg1OEh2VzJQUGh5ejAvYjlKZXhYM1UzQ3k1bVkw?=
 =?utf-8?B?bHhNQzNpeWI4TUp1emN5czZkQStSdzF2ZWRvdEhob2ZoTldsalRqK1c1TDRR?=
 =?utf-8?B?V29DZExLMytsVmtRZDBrRXg3OVFteUs2aGtwWEt3dkVONG9sWWlFbzhJd1hH?=
 =?utf-8?B?VE0rSkhRYklxR09ia0RZR001emVGL2hZdGtSODQzUDR6TGllZk1UN3M4UDlo?=
 =?utf-8?B?T3g1QVJmNm1HZWJwMG1xazhaZUVITm51UjN1RW1CcHduWG9jTWtYRUNwaTdu?=
 =?utf-8?B?bGNVL1FYRzl5U2hqMGp2TSszVkwyR1pXNW1od0hDK3BRV0F4bU5XVks5MTR3?=
 =?utf-8?B?VEdWUVVYMmZaSFU3cWJiSEVFQXdWUmJvK0Zza3FJK1ovL0k1OEJ2YUdQV296?=
 =?utf-8?B?bTlMYkIwNHNZUU1IQjJjcytEbDhJNHJLbWR5VlpmT3RLWGV0NFRKUldBVDZX?=
 =?utf-8?B?ZDNVK3pVUUZ5MG5QNkx0WWU5WHBQQjVPUTdvS1d6bUpQMVdRN0NmOWhvYndX?=
 =?utf-8?Q?7ld+3M=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WGpwTU03NVN0aG1nU1ovK3FjRnZQVlNxNVZvcjUxU0VNSGliUjdqZ2JFUXE3?=
 =?utf-8?B?SlhZcHRwcnU0eWc5ci9pQWNNeHZ5eWg3RE8xK2J4U3hBQTBFNmRRaW5WemxJ?=
 =?utf-8?B?YlJsSkgvY2hpK0VKQmU5bEhPT3JVSWkzZERPUC9Ka3d5L3JlbW9KSmxGaCs3?=
 =?utf-8?B?STBRS2YzN2cybEErUzJxVXgxVlhMaC9MM25PYnU5OFVnMFVUQTVhOTJFUG16?=
 =?utf-8?B?ZlgrVDdOSUEwUmpQdkFTa1hHd1VZdTgrNkNKUEQ2dTltL0tTaWt0bFpkTlhK?=
 =?utf-8?B?ZlE4R0k4N3VrMmo5N1ZZTFJ5aEROQVdlVzFpTFh1QndzeE5vZ2ljbk8zK2pG?=
 =?utf-8?B?MWdBMVlYZnNjYVMyUzJ3WmtXVWxUbGpiRzlqODFBVTNPcXpmc0tJZ3NGTVRn?=
 =?utf-8?B?Y2ZneHBZNUtXcEJ6dXk2ejhSYjNBcWpSbDB1TlNZSzA0a2FORVNzaXpkVmdD?=
 =?utf-8?B?SnUvTS9LMnRFKzlOWHhBVnBVNnYxZ1M4cUtUcFdzZzVWOFA1aUNjSHFKME9Q?=
 =?utf-8?B?QXZjYUxNQ2tmY1VCbzBxeEZKRGMwMDMvc05ud0draDRleVg4QU1GVWcvVGlL?=
 =?utf-8?B?bk5QVmZrT25FZzFaUkJyTWJpcDJRRUM5Z2REMzBOTU5sMUJlZ2xZNWdWREE0?=
 =?utf-8?B?eE5OVHNTMnNwajk3a3pFVTRubllEUHVvRmh1STNtMmdUZXpzWVF3ZTh4ZU9I?=
 =?utf-8?B?dWdjNG9LWmRuVWZRSjNJUk0ra1Jxb0x5bEtGZlluR0lublkycTVoaHVsTzl6?=
 =?utf-8?B?emZLVWI0UnJRcTBLWlBCQjMxWkdOVGlPcllTNDJpdXlCQ3c2VFdpdnB2aVM2?=
 =?utf-8?B?dzI4bXFzV3V2MTJ1WHJnM2FoK3RaNytueEhWSWxOUzB2RmN4cHJoWjBpWS9U?=
 =?utf-8?B?dm1nSXMxemtra1JzRVFTcHdYZ0htWXcycHNhenprM3J0TjBDb291U2N1RmtF?=
 =?utf-8?B?L3N5enhQVXJXWkpUZlpscUx2aW1ZVUkxT2t3VFJSZ1NBcWRBa0w5SVdLaS9w?=
 =?utf-8?B?bWxFV3IvL01aUjZvZnNTRk1VNXRsYTZadlh0OGtLZjBzaUhMYVZ3L2hGRzZQ?=
 =?utf-8?B?Ulh3TFJmbTNNcGwvSEFLZmR3b0VDek9adlZVYVoxOGJMK3ZUVDBjVjUzYlRh?=
 =?utf-8?B?N0RERnRuZXpOanRDRmp6a3R2RVB1QUFRMmd3Z1hwZkN1MFl0a1pMWGNzbmll?=
 =?utf-8?B?OVBPZzhXRVBZRi9NeFlWOGhrd1k3TWd6SnFSMVgzd0tUbE9mcGFYUWYzVi9K?=
 =?utf-8?B?UnVYTWpCc01GV0lDY29zanJGa3RNTVBjWklGa0VhbUZIeTlOaWhBRDNNUG85?=
 =?utf-8?B?blJQUWF3TkN3d21adDFWbi9GL2FIaStOUWlWMW1YeGNGeHpXNHR3MnBVQXUr?=
 =?utf-8?B?OW5abHZ5dnQxUzM1YkU2TzQ3ekRvcVpLTXoycWg5WkxOSVZDN05HZVgxaTR6?=
 =?utf-8?B?dmJWR2U4SDJZeVJwdDFuTXBZaGVxeXJLTThnSVRRVGhKVlRhYzV2cy9yakFW?=
 =?utf-8?B?MWp0Smk0dWxmQndlQmV6d0E1VUtiSUVVaVZFNUtBbVdhSnRnQlY5RW1TQkow?=
 =?utf-8?B?Wk1JZFRtUTRJZEhDcjdWV1lITGEvWjcxdzB3ajl1ZitheTVyT3NkQVhqUDM1?=
 =?utf-8?B?RUVXcUNZejduc0ZIQk9jaEdlYzNBL2Q0c0N1QkszVjVJQm1KK2pNbHRBREwr?=
 =?utf-8?B?dW1sbXhSdElJS1VoTjhCVEtJbXFHME5ES1FZdHl4dXMxYmZ0SlFHTjdwcFNW?=
 =?utf-8?B?dy9XV1NwUUhQcWY1Q1BuRFVBNCtpRG1sdy9UK1FBTjZIdzUwcnFDUzRnMWtm?=
 =?utf-8?B?blJ2dlNtUUhXeU15THJRWDJpSW1YQU9Vc3d1cmh1K3VyZ3p0WjdFQlhJMmFG?=
 =?utf-8?Q?n/h0IIMr8vzJc?=
X-OriginatorOrg: sct-15-20-9343-9-msonline-outlook-c6799.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: cfc7c430-577e-48c8-a7c4-08df61d008ce
X-MS-Exchange-CrossTenant-AuthSource: CO6PR05MB7793.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 15:10:24.6236 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR05MB10704
X-Mailman-Approved-At: Fri, 25 Dec 2026 13:45:19 +0000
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------05ExDKn0lKzDFmCgUVWfzjED
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Michael, Dima,

I hit the same problem on an I225-V, also with a link partner that does not
link at 10 Mbps. Allowing 100 Mbps in D3 fixes it here.

Hardware and software:
- Board: ASUS ROG STRIX X670E-E GAMING WIFI, BIOS 4003
- NIC: Intel I225-V [8086:15f3] rev 03, subsystem 1043:87d2
- NVM: 1082:8770
- Kernel: 7.4.0 (CachyOS, igc source identical to mainline v7.4)
- Link partner: 10G/multi-gig port of a NETGEAR GS110EMX, 2500 Mbps link.
   Netgear lists that port as 100M/1G/2.5G/5G/10G, without 10M.

With the stock driver:
- ethtool shows "Wake-on: g", ErP is disabled and PCIe wake is enabled in
   the BIOS.
- In S3 the port LEDs are off and a magic packet does not wake the machine.
   A capture while awake shows that the packet arrives.
- With only 10baseT/Full advertised (ethtool -s eno1 advertise 0x002),
   there is no link after 15 seconds.

I then built igc with the attached change, which clears only DIS_100_D3 when
magic packet wake is armed. A debug print in __igc_shutdown() and one in
__igc_resume() showed:

   PHPM before 0x00045288, after 0x00045088
   WUS on resume 0x00000002

With this change the machine wakes from both S3 and S5 with a magic packet,
and the link comes back at 2500 Mbps.

What I have not tested: a link partner that supports 10 Mbps, S5 wake with
the stock driver, and the actual link speed during sleep.

The same change was reported to work on an I226-V:
https://github.com/ublue-os/bazzite/issues/6270

Is a driver fix for this still planned? I can test patches on this I225-V.

An AI assistant (Claude) helped me analyze this, write the change and draft
this email. I ran the tests on my machine myself. The attached diff is what
I'm running now.

Thanks,
Andy
--------------05ExDKn0lKzDFmCgUVWfzjED
Content-Type: text/x-patch; charset=UTF-8; name="igc-wol-100m.patch"
Content-Disposition: attachment; filename="igc-wol-100m.patch"
Content-Transfer-Encoding: base64

LS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnY19kZWZpbmVzLmgKKysrIGIv
ZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnY19kZWZpbmVzLmgKQEAgLTY4OCw2ICs2
ODgsNyBAQAogI2RlZmluZSBNSUlfU1JfTElOS19TVEFUVVMJMHgwMDA0IC8qIExpbmsgU3RhdHVz
IDEgPSBsaW5rICovCiAjZGVmaW5lIE1JSV9TUl9BVVRPTkVHX0NPTVBMRVRFCTB4MDAyMCAvKiBB
dXRvIE5lZyBDb21wbGV0ZSAqLwogI2RlZmluZSBJR0NfUEhZX1JTVF9DT01QCTB4MDEwMCAvKiBJ
bnRlcm5hbCBQSFkgcmVzZXQgY29tcGxldGlvbiAqLworI2RlZmluZSBJR0NfUEhQTV9ESVNfMTAw
X0QzCTB4MDIwMCAvKiBEaXNhYmxlIDEwME0gbGluayBpbiBEMyAqLwogCiAvKiBQSFkgMTAwMCBN
SUkgUmVnaXN0ZXIvQml0IERlZmluaXRpb25zICovCiAvKiBQSFkgUmVnaXN0ZXJzIGRlZmluZWQg
YnkgSUVFRSAqLwotLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2MvaWdjLmgKKysr
IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnYy5oCkBAIC0yMzMsNiArMjMzLDcg
QEAKIAlzdHJ1Y3QgaHJ0aW1lciBocnRpbWVyOwogCiAJdTMyIHdvbDsKKwlib29sIHdvbF9yZXN0
b3JlX2Rpc18xMDBfZDM7CiAJdTMyIGVuX21uZ19wdDsKIAl1MTYgbGlua19zcGVlZDsKIAl1MTYg
bGlua19kdXBsZXg7Ci0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9pZ2NfbWFp
bi5jCisrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9pZ2NfbWFpbi5jCkBAIC03
NDg3LDYgKzc0ODcsMjAgQEAKIAllbHNlCiAJCWlnY19wb3dlcl91cF9saW5rKGFkYXB0ZXIpOwog
CisJLyogVGhlIE5WTSBtYXkgcmVzdHJpY3QgdGhlIEQzIGxpbmsgdG8gMTBNLCB3aGljaCBtYW55
IG11bHRpLWdpZyBsaW5rCisJICogcGFydG5lcnMgZG8gbm90IHN1cHBvcnQuIE11c3QgZm9sbG93
IGlnY19wb3dlcl91cF9saW5rKCksIHdoaWNoCisJICogcmVzZXRzIHRoZSBQSFkuCisJICovCisJ
aWYgKCFydW50aW1lICYmICh3dWZjICYgSUdDX1dVRkNfTUFHKSkgeworCQl1MzIgcGhwbSA9IHJk
MzIoSUdDX0kyMjVfUEhQTSk7CisKKwkJaWYgKHBocG0gJiBJR0NfUEhQTV9ESVNfMTAwX0QzKSB7
CisJCQlhZGFwdGVyLT53b2xfcmVzdG9yZV9kaXNfMTAwX2QzID0gdHJ1ZTsKKwkJCXdyMzIoSUdD
X0kyMjVfUEhQTSwgcGhwbSAmIH5JR0NfUEhQTV9ESVNfMTAwX0QzKTsKKwkJCXdyZmwoKTsKKwkJ
fQorCX0KKwogCWlmIChlbmFibGVfd2FrZSkKIAkJKmVuYWJsZV93YWtlID0gd2FrZTsKIApAQCAt
NzU3Myw2ICs3NTg3LDExIEBACiAJICovCiAJaWdjX2dldF9od19jb250cm9sKGFkYXB0ZXIpOwog
CisJaWYgKGFkYXB0ZXItPndvbF9yZXN0b3JlX2Rpc18xMDBfZDMpIHsKKwkJd3IzMihJR0NfSTIy
NV9QSFBNLCByZDMyKElHQ19JMjI1X1BIUE0pIHwgSUdDX1BIUE1fRElTXzEwMF9EMyk7CisJCWFk
YXB0ZXItPndvbF9yZXN0b3JlX2Rpc18xMDBfZDMgPSBmYWxzZTsKKwl9CisKIAl2YWwgPSByZDMy
KElHQ19XVVMpOwogCWlmICh2YWwgJiBXQUtFX1BLVF9XVVMpCiAJCWlnY19kZWxpdmVyX3dha2Vf
cGFja2V0KG5ldGRldik7Cg==

--------------05ExDKn0lKzDFmCgUVWfzjED--
