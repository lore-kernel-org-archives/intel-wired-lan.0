Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6537606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6209CEwW;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Grkguoxc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98D5160F3E;
	Thu, 17 Dec 2026 18:26:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZhV_qI3PvV_P; Thu, 17 Dec 2026 18:26:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A6CD60F8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531992;
	b=jCgyifmL+osOTH9pUurYd/JLgqltNuCuUgw3KlJVXNoS4azheX8h8T7jiulZ+UmLQ9IZ
	 xMKCgVAH9yD+cmfmlTPFxQnW0+DecRZJvpQpR0Y030MeQJnHufdOiWj7y3V3VHiP3pZCw
	 coT82zpW9Ki+Tlg58EL6OCwc3z0CNxgI9KJa8/0TVAfCmylWNbg39NYDfvXR156tIS7Mg
	 MYYmSq3XOQoRnQsO4NkSytjxEft7IyJfJvq3OkNaQ2DcrxJIE5IzjPlG5kVSARiH7bJ3S
	 DBd70iLv3tNo6J6sT7LeWOpLXUnMhj72zr0HW96iIP87dcPNrxx7bJAE5sOYcOWS1qA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FA1TG6IoK/2DYu7HIMhMTF6ql6R0hov+Y3FpZJ5i3Uk=;
	b=FXK0zm06P1hr+qbdQifK+3c8SxEXl+BBolCJmfSjwHjrqrzzS2PmZRWL+6kS6UpjHgBS
	 ly+5bKpvayIvGfzN3VVtJGWV3VGUpZKbphgoB2iWk/EnvAeG03bop/nlaRfJnZ4SXuHKY
	 Tqt2qCOlrMpz/Y2AEW9kCFHwCzH2EO1Fnd7zQBKCym7/QWyb493hD2LOP92seRDIx8Gr5
	 rB54nbrYkR3otHjuU1Xcx8ViDKWIp834vfqRWf5Zr2An0O30LvXt/W2+nQj4sqJKoAUQ4
	 KZOXFoLQ/7X9JLx+TphuIZGe2mxjRA5fU8ScMrKglePMOBd4qAYYys17MUIKeza+4Nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797531992;
	bh=FA1TG6IoK/2DYu7HIMhMTF6ql6R0hov+Y3FpZJ5i3Uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6209CEwWEb2zfS7Xp2o6E+94YITmBIn7dH6lVeaq5bymOIVf0iaseNpD5i4eJTLnV
	 qsbVdh2dLpyda0l5HIdEm/V4eUsrOBDU93aDChxE1xS3GJm5o3XWlqFZWUpRSdEYhr
	 bZCUPTPfk8WGAyQOkQ+cwFETLYzD7p53owcTTTV7soeuHC2KL/GY3Xa41AU6gBlRSN
	 mgb1+ZffQj0n7DNSAmSe7NkqZal1B9dBH/6i18l6FPIOnoGEKFzVb4T1h4jQfhawKa
	 IS8/82kArxTfoZtZFxUa7IcSLrVB8grKQfOWu3B2IQQR2n/UvUcivNXZN6FpLefSm/
	 7D1VCzhYivh8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A6CD60F8C;
	Thu, 17 Dec 2026 18:26:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0822FD3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:17:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 05AC481EB1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:17:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j7al9354XDs9 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 09:17:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0632380FB1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.107.201.0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.107.201.0;
 helo=ch4pr04cu002.outbound.protection.outlook.com;
 envelope-from=icheng@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=Grkguoxc
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013000.outbound.protection.outlook.com
 [40.107.201.0])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0632380FB1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FA1TG6IoK/2DYu7HIMhMTF6ql6R0hov+Y3FpZJ5i3Uk=;
 b=GrkguoxcGhqr49TpjNNhJgevkAhp6RtPyeSwcZEIRwVpi6jnCKvjr06EmkAhepDaFo16WRebTZzmL1g6TA82QsZ71VGsT3oumCPEAfmFBNayvDcXqb0/tw3wvRosBmyoG1g8pLEtcEXfnI6se/nT5ipiWaVk5eELIwltGCwOi1kZ36MWAM3PxYqffQbuxsd3l5yyzV6rMnpHsPG9tA1n6q3mMXYX+O06vQgcJQUIwBTVKl7+RhS8fXQFQjC3+40sYg5UJ0HlANiDGAte7k/xJwtUrgegzuXrVIXDHjcOozxKDPDDDLonYYTJvjclodhOzA1M7pbQjlDGzylYaWowCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:16:55 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:16:55 +0000
From: Richard Cheng <icheng@nvidia.com>
To: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
 dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com,
 djbw@kernel.org, karol.wachowski@linux.intel.com,
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org,
 yangxingui@huawei.com, James.Bottomley@HansenPartnership.com,
 mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
 linux-crypto@vger.kernel.org, qat-linux@intel.com,
 dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com,
 kaihengf@nvidia.com, kobak@nvidia.com, Richard Cheng <icheng@nvidia.com>
Subject: [PATCH v4 4/7] cxl/pci: Skip HDM decoder checks on PCI state
 restoration failure
Date: Thu, 17 Dec 2026 17:16:14 +0800
Message-ID: <20261217091617.24097-5-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU2P306CA0046.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:3c::12) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|BY5PR12MB4099:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bd64941-e8e6-462d-6412-08df5c1e7e76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: cwsq30me34pyJ0G1Ni1AEAesVBbR2X7byrbjPjYRlZbK9UC95w9hm3iO3YPZbdp2NfpwQSMaRNCTb8Dw3wFKgYq8bW398UYSwAy/mPJxvkQjh+9DszpnN/3VM/cf5IjvN2tdKqTwH+ziEaOmGJYjh/veWj15ezOyFn7zJS3eSrOGuM4ZYrABjR9WtWZNMmTmjyQlBVz0nBUHbV1bRm4Y1WtjVAihCZ+97M3dE4HJ/qAOTmnpPmJtkiWsYx9rPlbdJ/qXZyQmoiDnNlYWfyjJ3m5X5tG1bYUpJkcl/yUoSlQ3a/9foPnsbNLupvxfbY8s3Xks3JGrOOEVrirscX8EEcAZYiVRMqBrJK+bn2SHUxiEw5RyV17whSrL9BR7+jQ1jfC9msgQphO+Cdk3UFYBwJoJmoauYKEUhwf4vKgHKh99KZBrEdsew9Ey1Qelmcz03Tyzh5KccE0P01uMu3+Bc/XeOX2XlIqT9Qr/cPBuloyF89bpzVIZgeez+rpjn5Ka8Nrb87grl3IWk8QNKomEemVmUrIlyk+r29ALu1sC57KQE3uThExkE3L/NWrmQ6KndA5fYjgPNaLiAfZK1wW8Q5tYv41gnyfoayZntJHp6ccOjJEjPGXi4uoj1PGgdHClqzVyaiXmwe3dT5OckqKBrquJtLnAoVCpopJjpDWsp3asQQZ1MkuxZWg1QNBDRjy+Gyp1AxsyTYt5R3RTTdbevQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RQSNodStpjHK6h9tGI3JrLq44PY7kEMUNJPKj2LZ0kHuXHqnNDGj0Jeuig6p?=
 =?us-ascii?Q?12NGSYbe+ZiV+20CFdTLu/AtvVPxlNUdbJmvBlVlnKYdRrZ2vfvEpDnfGx5V?=
 =?us-ascii?Q?x7+IsOTfgoQRaIONsUDFgeQizVXdK5vhkEabhv+3dd5cYwch62YbfclGIHEl?=
 =?us-ascii?Q?tqEt6bfoIBpyR7CHRzoSWjYvaHgx/kcIRJW7sA8iZFA2WpBF9d7XSza37qmB?=
 =?us-ascii?Q?VuYnTBcs1skZixWc734a4S6/RzmA0zmkrSnpv2kybP8wuz6Hbq+20A32MRh8?=
 =?us-ascii?Q?/COplpGU7qYX3EIVLGoXJzRHTGP/TgfSyOM7GWmvqPlcImDdmzdzEG6oJPSS?=
 =?us-ascii?Q?uoDFNxtlTvcNZBuERlVS8qD//BIDZscqRzG8iq/vftaubpPkb/Z55w59szKn?=
 =?us-ascii?Q?bikALqrgJBvTAAK4O5WySObZwM0YnExvyIg7S3+0kxy54gBM2couC/jeqiOZ?=
 =?us-ascii?Q?X/E+D1y3P1IXw1DyvZ4PWRnoHoGr0MHFr797MoLu+FU0P5PNK0TGORWxU63P?=
 =?us-ascii?Q?Y0+KGmivRw0zGmdtzpdSUi9PjOKg6f/n6FHvIitg4s38UytHGnn38F9F98K+?=
 =?us-ascii?Q?7QpjgLYjCKRLWsIIVv+iHecAKkP179r938iFxnxguXN5GGzOaCNy+GwfO2ay?=
 =?us-ascii?Q?tq/evb9K4xYRQAqpUF1gco4lD+9XGjEe86cIKnusYg0hcqljHohXbMGUiBUJ?=
 =?us-ascii?Q?cklfO3RtsUcUn7AZVkXSXKytVxnd/AcPQRhMJmfBejP6yDlhe7YJ9dHQf8by?=
 =?us-ascii?Q?aAKOfW89W2xEtNMFg8ZKM1Xh45TEzHuVNKdqheHoXf/WptNpVpKK8K/xT7va?=
 =?us-ascii?Q?Rb87MvtxIi9Tbkh78yHoajnro04ZfFW4JiWCrkupjNlROqG3tbpuAgVXhEjq?=
 =?us-ascii?Q?YZiNtGL+zBDqacYnK0wJ4oxFQOUs/2K6HVIHKVGR5Y6h8OAw6PwpaWxfFzKz?=
 =?us-ascii?Q?QeT+WKyNzp0p76B95nZkS1oTaG41/bZ1s4wvC5cJm61w12CJSKyTHp32JRMJ?=
 =?us-ascii?Q?1OmH5kL+yo/Jq7TS2mMrETArHTRXfAx5Pw7nwpJ43ZAbGLq+PHumDbvHIPNu?=
 =?us-ascii?Q?RUHP1mHkWD1KRy+86ho12XHem89eYBC7ecb1NU/K+wEzbDMyl/cf243eGUOQ?=
 =?us-ascii?Q?V9hD62mecVHK6Em2Irg7Z5DJbymkCAubF7IzBYO3+3XLwkvYt7I6RZWgrM4a?=
 =?us-ascii?Q?aOuKziLFIGa+PzoFEV9R6FzASdOCanmOJKrM9ZkLAi3XeNVeFt9dPIDBknPV?=
 =?us-ascii?Q?jocWUfzxXsRD1XhnVsJ8Evosat9mvZPZuj14tIoPa/YW0mw6lVPc1cIsDaWV?=
 =?us-ascii?Q?eMUctoM4xkpPBTJqLe+9d0vZw/vOQwtQsRpgmvVN/bxhauZV9BxTFFpJiXpI?=
 =?us-ascii?Q?S7jHchC08p2bbKJ7x6ZTvl1tLiqRuPpVWXDyNYSSTI5ApNQbmJwi0ctpGx1+?=
 =?us-ascii?Q?qyYzarH7ux6nBzMx5Jw/gAmAl7fVevviDnXjLgSuzBmmHnFyMS7lECXMO3V7?=
 =?us-ascii?Q?EiE67xWQcHAVPlGeR2+61aLYOUocCpbXfLCaioUB4V9F3Do4abz8XPlZDG5R?=
 =?us-ascii?Q?ZQFRKVfDjbtHmgi3cYMAgegS9SPvYKVmm3bQvl3uePcnARLZvxUjYXv5h8Qc?=
 =?us-ascii?Q?Inpki2I9+UhxSSwyKEPNFGxMKWuogSTGXKcrI4H0K1fRAIRNqvWuyltyi0nI?=
 =?us-ascii?Q?BPHNoTUgUeqceMLT1rj+xopwJ1lXZ3Vy6U/4JgNBnCIQEHwuYZVDFBh1tpkL?=
 =?us-ascii?Q?Gh1Ksm5k7w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bd64941-e8e6-462d-6412-08df5c1e7e76
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:16:55.3209 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YiU8WIo1/hhfBuABQk/fojs1M89QprlrB/kts4tPXmh3sdQHNJIKkzR4cz+mlQYI0fjPZDD1Qpp6EGKchjPghA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099
X-Mailman-Approved-At: Thu, 17 Dec 2026 18:26:27 +0000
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cxl_reset_done() reads HDM decoder registers to determine whether
previously committed decoder state was lost during reset.

If PCI state restoration failed because the device was inaccessible,
accessing these MMIO registers may trigger additional errors.

Skip the decoder check when PCI state restoration fails.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/cxl/pci.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index 8911bfde207a..376bd8f96745 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -1107,6 +1107,9 @@ static void cxl_reset_done(struct pci_dev *pdev, int restore_status)
 	struct cxl_memdev *cxlmd = cxlds->cxlmd;
 	struct device *dev = &pdev->dev;
 
+	if (restore_status)
+		return;
+
 	/*
 	 * FLR does not expect to touch the HDM decoders and related
 	 * registers.  SBR, however, will wipe all device configurations.
-- 
2.43.0

