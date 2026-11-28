Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04CD606A323
	for <intel-wired-lan@archiver.kernel.org>; Sat, 28 Nov 2026 20:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rEHMiqDI;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QEh2KqxW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8319C40572;
	Sat, 28 Nov 2026 20:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kZmSWvJ4raZE; Sat, 28 Nov 2026 20:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BF3FB40626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795899504;
	b=ni3p9sIHQK24Tiz4vsHm9hzJzSCnIkMCQQitqii2vOWXWXoKPzH7+EGHqEtL50vyu2WX
	 GteETj24dkeiEILL9JReuBinRXxD4+bqKvJSDhll5kWhjIRY18lA9eqx/MNcFgAccUCMD
	 EKCbTuusKjKOjbqia11c9soODHNCDHgRG+LmerLK7iVjihiIiVDvcfNG38VEraSkVe5fe
	 kNZLQST71m4ZIssW+iogNOpS98y4FdpX3x0+VvDoVG4ye9C84VgaVcR72JxRSfnX+VNwi
	 NCCN6Fv7142j8hgPXHcIzzJfbv8xqrIYRt/x8TyOD3c4Gb9+Pg2ZpEDeSZFde1ldDvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795899504;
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
	bh=gxjgwNq6mAyRCfnv6NgKiEHo+n4SMe06/QblfLSlZvE=;
	b=f5/WtSFOOCzIPlj89+jZuyffpI4iRJZLKmLag4YJFGPQbUqGOoPUo8GQ8VUCTLXpIJk9
	 HK8DYzha4WIKztQnMDITIaPiHW7A+k/L+wOWmUywHg/Jd8GE3JX/CcZHWWBLNiS4BKyML
	 3HEHjhBPVe3kUhZg2s+StFZboM6tHWCrCm0AARwUPpnsY5mZBMrd7FmyD6DOztQ29QRMC
	 h1K+NSuGd+TCiG7FMbc/iHKWjFYpEqIKUjT3Z+41sVHJ5EHIPwQSzcIz5xF4C8SNfhgsc
	 TsIshk5mv6ckJSkdJMSzV7OLe67qT9MuMp5mOV12c/4Z6K6hiwLPriNniekZfoHVmNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QEh2KqxW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795899504;
	bh=gxjgwNq6mAyRCfnv6NgKiEHo+n4SMe06/QblfLSlZvE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rEHMiqDIr+cBDAvQz52D0zlQZ/oB14WyEP5aYwyQYjT0ym3c/39YKRr4HGSTm74Vp
	 Z9jR9SfkNAPU24DwDqr4bb5zHtikjqTzCNX1iVMQQ9ueGiiBrQ+s/fkEGTduz6D+9a
	 dStUqqC8zhSuDkw5qEWtJPfMgqXVUKo8GI7T9Oc3a52xngdkWh3AvysMHKr5syLoGd
	 DN7MxIEUuvq0jgefv5ebWDPPa3jUwyayDcA6C7wJSNxRqkH52nBR6CxOM0uOR1xFek
	 1HomuAq2FN2oaaSoM/ADb/MDYpl+C9ePi/iBYUX1HNkpznKIaL2aqTUkzwFJXmbcwM
	 h5xeOAvf3h57g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF3FB40626;
	Sat, 28 Nov 2026 20:58:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A59C1266
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:58:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B41D40626
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:58:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fI0g-xG3rIiZ for <intel-wired-lan@lists.osuosl.org>;
 Sat, 28 Nov 2026 20:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DDADA40572
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=moriyax.kadosh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=QEh2KqxW
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DDADA40572
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795899503; x=1827435503;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Kois7+TSigXsVRtFQNqi03fHsoiKzNWHhVjufVs7MG4=;
 b=QEh2KqxW8XmN7oLhEsHT4vY+DZdXRZLLkbzxXT21HzuBFlxrVCZV3Lv5
 aKmdxtWkWG08veIS/ca8fuGA9vf34jMLn8AvvNN1s0zAVVB3wEmUFbr1h
 VtPlllCBfU3xtc2Li7shQrZfM/goQ+wVEJMYTgSVy+BRx9xatNYX1aVP0
 r/Et+mpVA9QHmUFLyjAfiVUgvw5/yKSYnwJy90LFOak6rr1xTHo5p1NAE
 8CB/WvfU+MgIokSYa25/p8M9AsJeHkP2XIYOeuxaTqB+PnNLed2C/gfCL
 1LsNZis0VkNbAHMkGQK0pEH6CcspLm2Mq2QSgmR8NB+nFwPjG0zXoq8C1 g==;
X-CSE-ConnectionGUID: mnShpBuHT/+V+575aEpq+A==
X-CSE-MsgGUID: y/cakh4LRe6vN234ZZ3rxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4649289"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4649289"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 12:58:22 -0800
X-CSE-ConnectionGUID: ePhrbtTlQFSOJPX2uN0Lbg==
X-CSE-MsgGUID: obx2IePQR+qx0fmDLqdBCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="12402089"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 12:58:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:58:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:58:21 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.7) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:58:21 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 20:58:17 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:58:17 +0000
Message-ID: <3775ba94-72a0-482d-a8b5-d281364d9c98@intel.com>
Date: Sat, 28 Nov 2026 22:58:10 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/3] igc: prepare TSO and checksum offloads before TX
 timestamps
To: Eric Dumazet <edumazet@kernel.org>, Paul Moses <p@1g4.org>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <aleksandr.loktionov@intel.com>, <chwee.lin.choong@intel.com>,
 <faizal.abdul.rahim@linux.intel.com>, <horms@kernel.org>,
 <vinicius.gomes@intel.com>, <sasha.neftin@intel.com>,
 <matthew.vick@intel.com>, <aduyck@mirantis.com>
References: <20261026091549.605810-1-p@1g4.org>
 <20261026091549.605810-2-p@1g4.org>
 <CAL4WiioPvWBTb7uq2ny=AApqoDst6fFr6pVYDjw+LfP9UB9q2Q@mail.gmail.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CAL4WiioPvWBTb7uq2ny=AApqoDst6fFr6pVYDjw+LfP9UB9q2Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|SJ0PR11MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fdd19aa-1853-4dbb-9d9b-08df4d9253bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: HunSfx5cezkji8V54hW9wvAX3JqUZ8qC1UhikGY+PWxqRnOdXKYcpgaU9NM+y8C9bGL1XDTs0e/ANnsmmgy5Feq9b7/huEYhDVNyiHWlzfWc5udaZEmeGxaPApptY5MyqhQWSxGexqCRB2VWR+BiwLxvAzBSDpWPuCAU/oBtAMYwQXVlUA+NjsFfNL+4EXXrRlY4Ll0pRWwD0bqSOtlSSSQhhmVop+uh+g+tyboZ1amrffutK1nx5g4cjLGh/a+MLizuSTCxntnFRHkjPWtdM/G8VyKkoXP5FW4scQRqS714jf8d/I86+PCjyV3Pa3G95lHTTs1AGKfnnFHfLtIOUKAesdDGKQL5bck+6yJw4GyRVY9b24wryeM/TziHmyJjeKIhng9m+Hyg4aMkIv80ud4vFMJYH+cVl3EDn67m7N62Ek6mbQtvaCAWsFcwnkrXnBHSCRXpGxYM2JTnzHJWEK3SPQpgoRgdBULrHfA9OsqhR4uOWcMq5hbsgGCIKhc9zO9CyM72Xmr/aXdaEJGB/+SIwrtGvQsoiAsZM6n7ohOicw5scDwl+uAOi+I6LfqFtWHrKDY6G5wIbmhfYDnmbiZ4+p18uJ3tSAgMViBYtZpBkgwHZK9y0QUEmZJKIfPdtLElMRaLtN0xahrRxA1bUnnNsAqSCLLwIfHanzBSGLc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4645.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eDRUNXYwWHVRK3pYTE9aZWtWSGlHYUNCNUpTcEJvS3dxRlNWV3MrTUprN1Y1?=
 =?utf-8?B?QnNlWDVEaWVDaVR4U1lmT25ILzQvcXBjNW9EUDB6ZUxMcHRBZ2JZV0FLQmZD?=
 =?utf-8?B?UTlMUzBXd2VUb3pYME5qT2FYdEp6ZjlFb0Fxb1ovcm13MVlaRGN3TWFXNVJM?=
 =?utf-8?B?K1hWZ0ZvMWZYMElpUEozUkV6dkdjTm90Tk9KZUdKYWNCb0YzN0M0aUJ5ZUw0?=
 =?utf-8?B?eTc4UWgrdGJZN0ZUT01FdXhMdnNNWC9YV3dtZDNBRldHeTcxSms0SjlBdGVH?=
 =?utf-8?B?Qkg1bFlUdjFuN3FKYVRIVk53WFFMUG9Kd1NJWWNZWVdpTGpxcFp0dmZpVnZx?=
 =?utf-8?B?bzNNVkJnZUlodEYybm5oc1htTE1LSUZlMUk4bDZ4c3FRd3NtelJWQXFMaUdT?=
 =?utf-8?B?WTNFVWozZlpiMkg4MVA4dTdHMVVMRmduNm1nekwxN1R3K3ZvQkZtMlNnZ2g2?=
 =?utf-8?B?N2taYUc0aW9QZDZwS1RVOWJ2c2VHdDcrMEVKc1JwY01xcklEK284YnFsT3pS?=
 =?utf-8?B?cFQ4KzJGSkVGejgzck81NTlyVlVpR01jMi9Eb0h1dy9ZYk01azdVdCtOKzc2?=
 =?utf-8?B?dk9oSTErOExENWEvdUx4anZXUVhnaEprRnVwN3RkaE0wVEJINnBJaEZUOXh6?=
 =?utf-8?B?M05tNVdBOVRWcU14VGRsOHl2TGp6Y3R3aFZIUFBGdXArZDRmTTEycmJRNmtR?=
 =?utf-8?B?YzgyR1RGZmcrRHRhOUxMemdSYmozbmEwN3pIWGh5VXR6TkVFM2ZxOXZWQlRl?=
 =?utf-8?B?aXFXM3gza1FpMWpiTEdVaVZWMWJTeUxhSE5RNVJFTENCY1ErYWoyV1hnOEZy?=
 =?utf-8?B?d0g4WHNJOEFsTXJlVllISEJGZTNUeG1SZGVIT1hhdWxjWXZVSTkyNlFPVWtS?=
 =?utf-8?B?UTNxNmZsQ3lvczQrYVNtVG82ZUpUT2lrN3laVGJGblplRmkwekFEaHhDT1Jm?=
 =?utf-8?B?Q1E0TkxPREoyNk1kMDVPVDNEdWdSbktuZkxwdDIrVmcyTkN5SlI2TXZPN3BZ?=
 =?utf-8?B?Y2ZiRVJsRE5peVVMdSttVjQ4TXhaZ21adXpodVh2NjR5cTVFTjNvYXFwaFl3?=
 =?utf-8?B?eEhJcTVSTjBoaTB0bW1tTWJOQ3NsS1FEOWxETmd3M2NYdFJkVGp3OGhqYms5?=
 =?utf-8?B?TEUrdFlZR0tiRnFWSVNoaXBhbldDejJZNEtaU201b0pLUDIxWklVM1NKU2Zu?=
 =?utf-8?B?ZWxiZjUzRDV6dmcyZWN0Wm9zQnhQZW5YcU1MS0pzSzZXY0h2ZjFwVWkxU1N2?=
 =?utf-8?B?V0E2ZjQ4dCtreGtqM3djWGpsT2FiRElubkJLb1kwbHR6WXN0UVVYTE15WXQx?=
 =?utf-8?B?WGhsOU1Ic3A0eHh3OWFjM25RbUdSR0F2VXFERGZScXdZMGZvMXpWZ3k0NkZJ?=
 =?utf-8?B?RzdYb2g2RG9mM3Yxd09oYUt5dXdOeWxiRFBzckhMSms3Y2JtNGRJVURQbzF6?=
 =?utf-8?B?QXpJYTA2QnRNRFRxeGVYUHR6YVB5NUxQMEIwWTAvT0Juc0RpQjdmU2tsU0wx?=
 =?utf-8?B?OURsSUQvRUhhL2pnOUpiMFZncURaRURUeEc4aWRFeGYrcFFDcWtIai9rUDNX?=
 =?utf-8?B?d0RLczhoTUNoMlBlUUNBaytnSnBoN0Qwc1A1K01ZeTF1RERZM0J4QWh4WmM4?=
 =?utf-8?B?cGN6NlFualFkdFNXN1ZRVEZEZTExRE15ZnQxRWhtbUhFVDhYemM3a3BEb2l4?=
 =?utf-8?B?akIwU2FmL3Vld3lnNzRaL1dsUE1xZC9UZE1Ib2w2V3F6SFZla0hJWFZCQnlH?=
 =?utf-8?B?dlB3WTk5VkE2NTdIcmtzT3BzVGxKWFppT25sVFV3OTNxL3NIQ1JENGRYUVQ1?=
 =?utf-8?B?YkR3bFlQajRDeEFtSGlYcmI0TDAyN3Ruc0k2UExiNEZSTVIzRU50eXlGOUc1?=
 =?utf-8?B?T0laMnR4YmVGVjlva3hJMmR6L3QvWndKaFp1ZW5PWFJDZWRkbkVlNUY3S2tD?=
 =?utf-8?B?WTVzd29PdU51SUJvMmVvN3lsaHl6ME1jNlhianZDWEVYQ0x6RGxxTzMvTnZZ?=
 =?utf-8?B?K2IxZHZ3VmozOURQM2xtZDBnZ3g4Nk5BMFZ4L0pRTk5PZzZtb3lLclZMR2d0?=
 =?utf-8?B?RllEVWJCMzZBa0c2dzVWL0l0Zm5nYUNUNjNBdEc5NE96NEkzZmQyZ21aVTA2?=
 =?utf-8?B?UXpNODZsdVkxaGhpbENiUXlTczgrTnZQdEtyR2MwYU42RmFPR2xicDYvV2s4?=
 =?utf-8?B?WFIxcVRsSVJLUThiYy9KWWd2WkloUW5BRGNRSUVJT2VFdHJheHdsZnBoMGs4?=
 =?utf-8?B?ZTk5dGdKSGpmUERzcjhXQXFiaXk3dTA5c2wydGtNWVZLZ0VIWG91N215VmhE?=
 =?utf-8?B?ZlJpTlBHR3RSanNQeDVWYVFRNkhMcmNIemF4MUhoYlFxTGVWZTJxUT09?=
X-Exchange-RoutingPolicyChecked: CS9vMkyaV2nhn2mOCOJKFY5mgFhRaFdzEZLZrNJhOE8HwvZ5Q+6yc6jqz8Mu/hKpV/1taQ7OnaXv886KaPQdXFHLk5am+mqtk1XrOBLhmuJSHwRuDTU587s9eo8F3YjDjD6H5LrksFezdmasm6o/OtgimPNZaSy87PqvXSr+2YAQiy0m7gei4gTEbonWz0dVHhfCHX4KWTfUDrdsro8Jvk2P203NJWeFpp2YjFQ2j/Oq5G90cj2LKYsn6HC1XBS4NTh/iXhiwKACEneAippr3yquIAe+DLrA1y5X+EEL7bCcKQ8yMPlk/kZ6FqopcYfrudQruaRepIy3kmyfgpElkg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fdd19aa-1853-4dbb-9d9b-08df4d9253bc
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:58:17.6847 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xqY3Wi3fctTQBl3P+pbqza1TtuiD5QDkvZxP+Yr5NHiQUqQadNT2isQakWrrosNcsoOEkO61Mh1plzfZ0AzBbToCmEfLwUgYERdYd1PGIGo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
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



On 27/10/2026 8:42, Eric Dumazet wrote:
> Le lun. 26 oct. 2026 à 10:16, Paul Moses <p@1g4.org> a écrit :
>>
>> igc_request_tx_tstamp() takes an extra skb reference before transmit
>> preparation. For GSO packets, igc_tso() calls skb_cow_head(), which can
>> reach pskb_expand_head() with a shared skb when the header is cloned.
>> Commit c7d8bc3dd511 ("net: skbuff: don't BUG() on bad arguments to
>> pskb_expand_head()") replaced the BUG_ON() with -EINVAL, causing TSO
>> preparation to fail and the packet to be dropped.
>>
>> For non-GSO packets with CHECKSUM_PARTIAL, igc_tx_csum() falls back to
>> skb_checksum_help() for unsupported checksum offsets. This can also
>> reach pskb_expand_head() through skb_ensure_writable(). igc_tx_csum()
>> ignores the error, allowing transmission to continue without completing
>> the checksum.
>>
>> Move TSO and checksum preparation before TX timestamp reservation so
>> the extra skb reference cannot interfere with either operation.
>>
>> Fixes: 2c344ae24501 ("igc: Add support for TX timestamping")
>> Fixes: f38b782dccab ("igc: Add support for TSO")
>> Signed-off-by: Paul Moses <p@1g4.org>
>> ---
> 
> Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
