Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9451606A686
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aigHxUvr;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YxQOaxxQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5DB26071E;
	Mon, 30 Nov 2026 13:05:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vJs9O7qZv5gH; Mon, 30 Nov 2026 13:05:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B57FD60730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796043910;
	b=WYchE1TeMagKwAOkMMIps9nREwKjEoSMopgU/BxpCoUFt/7IRJDpIcA/6Kh3wddyyXBt
	 3hsS3sZUHILTLu7foPLwv3dDhIst/W0xSCfd82Cp8uzdfLb8AyLiFoSxiJpHxZsHQSWNz
	 eAO32qfFadpXtD+JXeI0Rl0di3V4Rjf2OQw+hcSlpJbWHrPg4XkSbW0CWio6+d6qkzHYD
	 jlC9bATKuTiCS7OyE+Dg/aB+eCvIWaqSOZQpHsRsdV6AjqXH/z5Hb2NrceX8INDTy7g08
	 pq0caHx4AN/1cTZ9TdiowRLNDJElSnYXydKPZWoPWD8S2d66w7GyhBrDhOrUU9ungYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ttLfwP9L2MQs1XS1I0Hxfqb2lkA43Ax9oIFvhq6v7Yk=;
	b=ay9dQrVs6S146wgEvCyK7LxtdDjavO3U2wR7tg/IFfvd3J5p7ChM+ZbpaAyhch7vCF2Y
	 /nfP2Grx2vL23YEpUfsD1PHXg5xXtbNHauOhZFGc8Q8ajGtkiQT6oFaD5/40pIP5aC++u
	 dm4wPRvBk7PK7SgawF1NGRreu27oPkkhzu+Hz8wNPWyTFkdomxD9U8Z4ssgZDrPtVFuPA
	 0OMvV2+dPmqCHTs5TeYbL8vV7xCGzKxEUkrn0uhbRtalEytUfob6o5wqyc+t77x4YcaWP
	 vJ+tHhZpfjLWhCpC3fTB4GzSt//K+WQH1vmwtdApDBVLln0VAizMG9E5v67KUGQHIJA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796043910;
	bh=ttLfwP9L2MQs1XS1I0Hxfqb2lkA43Ax9oIFvhq6v7Yk=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aigHxUvrX3Ss89K1QA3KYo4huh6fX6x/GLYuQbb2yCb/PPvMO0T9ALSoBhJ+ChxTk
	 NifhGzspInr7ly0pHqFZil6Yt/kB6Mg7WlbflroVhA9pvC9jyqlmYA6rle4A4ykFJa
	 JovGk4L+uuYMZKfjoMW6lGrpGM4S4CW3fZJdX8mYzEQinCgTgskY6G54XXFEi9x9mc
	 c4pDqIn3LWNxEhaGmWa8CmhJtc1ZFsXNXqbelYK14XD9cQAlyTaKSD+7LeafTYjIYo
	 /57hXXYOS73L7Rp1R0zVOCWtc9riDKBWD+dUQ3cRIJ1yBHYG6r+ZtYlw6YYIeGa8gc
	 8g1Gz9mtJWgow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B57FD60730;
	Mon, 30 Nov 2026 13:05:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C8371712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:05:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA4F740462
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wh0BoMGISWl8 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E4C9404A8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.48.65
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.48.65;
 helo=mw6pr02cu001.outbound.protection.outlook.com;
 envelope-from=petrm@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=YxQOaxxQ
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E4C9404A8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ttLfwP9L2MQs1XS1I0Hxfqb2lkA43Ax9oIFvhq6v7Yk=;
 b=YxQOaxxQRJ3o6telmk1xAmPnEz4MlNHet9tl4bdTwsVyi4kiBxRQQJEKoLz/06O225uMDkVM7CNZBGQg1Q+LN7X7igb1ddM+DEyRjjA0aidI/ZCtogEHSX2oYaupV+Cdp0ynRKzEQc1gzmW6FkI6ogIdLcwA9R/Bqt0Yw7TiqtntFNEWRKLN/lieAbr9l+5nOVj4OSijXV3fOEGAmjlbqHmEib2+oGDtmXSmiLIM/limSeuA9AWeJBQejeEqs+6Ok5fh+aOd3j3+Jv13ibt9j/dPCG5uaQuJyt6L72V4iAzqhsqePQODHyaEPa/yZ+fvM60hMVlptxNVEUV2n6ZfEA==
Received: from BY5PR04CA0004.namprd04.prod.outlook.com (2603:10b6:a03:1d0::14)
 by SA1PR12MB8744.namprd12.prod.outlook.com (2603:10b6:806:38c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:04:46 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::2d) by BY5PR04CA0004.outlook.office365.com
 (2603:10b6:a03:1d0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:04:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:04:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:04:23 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:04:15 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 <netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
 <razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
 <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
 <aroulin@nvidia.com>, <mlxsw@nvidia.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 <intel-wired-lan@lists.osuosl.org>, Shahed Shaikh <shshaikh@marvell.com>,
 Manish Chopra <manishc@marvell.com>, <GR-Linux-NIC-Dev@marvell.com>
Subject: [PATCH net-next v2 02/13] net: Pass struct ndo_fdb_parms to
 ndo_dflt_fdb_{add, del}()
Date: Mon, 30 Nov 2026 14:03:18 +0100
Message-ID: <3df82ebea36142bcdfd18866a882c2e9341f9968.1796041491.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796041491.git.petrm@nvidia.com>
References: <cover.1796041491.git.petrm@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|SA1PR12MB8744:EE_
X-MS-Office365-Filtering-Correlation-Id: 09c0ccf2-e5ca-425d-5041-08df4ee28252
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: uIxj7RKOZ5CeK523uTYo6qCgFWm79LsmnLAXzk9v7ynpENFPHZqAjYc1av9q5tlSJwOVnhBY8dVIdkyFslRAZXuiGz7J0s0RWVd+XRq30f6jZDwpOvhxodNFOiWp57Zx3K8We6ZAUe+KpjSCwlv6XNAxvnw/cwdhvewEsZfPJm2u82jsRdyLajutiTDe4WchdpADVJKMjLf1AMvF5toi1JhsHg1y2Cx+tB9iQZxg60/LMATioYO/xHctY+3oryNuQJ+9t4ghMmOez7uYjRmUJRLLxXYDmFQTPQ38F8USjHC+Kq9Z4FCnrTIljm4RLpFrMkmi/9xvULpk0Xouv/Ng9+7jlshiD05QNbAWmrb07kocMYcKabaLCRCNAtHeaLsJjeU6PJSAdHWkhAVPjPDVBhNQ60wra8H+Z1BJwBgrGgJX15dpuxhgwOnIhUwiD0IPuWYippbXbJgyKqTMancX1/C9llJ3XDmHZDlj06iS10DwaXQVopDrnL6y1W5Ho5uk3P6CnE7/TOBtcKmBDouDyKOcPl4B/GQM/q8WaiB5HPx/ojBIFCobvv5hdXwSETwgHRfSDv2yHMEYJswKxitdkkM08Df7z0pjBUd1HZvlfvtoeObcvIzau4+Bq3yLuJpAg02fqw0pxizWkhRf92gdaLzXS0W+cdP/saadRbG5D3ugzuHSzQxdmnH8XjQG1j2YlvUZbddTrV4RVjjrPlsU7w==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021135927099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zZrZrabvVWIWYHuBt6YeQcjvhJKFTehuA4S4OyPPTmnTZlEBfqB3jTDIwndj5fW3oyukkFlFHvzGvYky3JHpR6uouDhYZD5tVmgGXt/JhJTeWWYQ75FLb6+DCA/Cm8HE1KN8Oz4VfPisWkF/8JE/kEQXc9tQ4q1IZeyTDTLvM+CRynWFHqY1ptk9W2RGtYfqfSuuQyMQMskO9ykvc8qLcOGtQ6sXl1uLmNHgAaEAipsOdnOp2zWrJv5Grp2e6SbyAtDQm70yqMKvKQojkvZfikeRXXAVT23sHvRgfSHgEHvIqg2dUx63cgigAi8C3BNTK432CYub9u0lLGUpwETZlgRgobds4+XpCaIG1Z9WKwtq1jnSoDKp/uzrQZy1577Ox/ECqp97FSrnMud0APBgwIWmxWQFCpAq1c65dFSk/SPKUkVxzL3DaBQa0mQL3NZ3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:04:46.5609 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 09c0ccf2-e5ca-425d-5041-08df4ee28252
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8744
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The previous patch converted the ndo_fdb_add, ndo_fdb_del and ndo_fdb_get
callbacks to take their common arguments through struct ndo_fdb_parms. The
default implementations, ndo_dflt_fdb_add() and ndo_dflt_fdb_del(), are
called from those callbacks in several drivers (igb, ixgbe, qlcnic) and
from rtnl_fdb_add() and rtnl_fdb_del() as a fallback. These default
implementations have not been converted, and callers must unpack individual
arguments.

Convert the fallback functions to take the structure as well.

No functional change intended.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
CC: Tony Nguyen <anthony.l.nguyen@intel.com>
CC: Przemek Kitszel <przemyslaw.kitszel@intel.com>
CC: intel-wired-lan@lists.osuosl.org
CC: Shahed Shaikh <shshaikh@marvell.com>
CC: Manish Chopra <manishc@marvell.com>
CC: GR-Linux-NIC-Dev@marvell.com

 drivers/net/ethernet/intel/igb/igb_main.c     |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  |  6 +--
 include/linux/rtnetlink.h                     |  9 +---
 net/core/rtnetlink.c                          | 42 +++++++++----------
 5 files changed, 26 insertions(+), 37 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 42b2fd3ed95c..b2efa0a1fa07 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2531,8 +2531,7 @@ static int igb_ndo_fdb_add(struct ndmsg *ndm, struct nlattr *tb[],
 			return -ENOMEM;
 	}
 
-	return ndo_dflt_fdb_add(ndm, tb, parms->dev, parms->addr,
-				parms->vid, parms->flags);
+	return ndo_dflt_fdb_add(ndm, tb, parms);
 }
 
 #define IGB_MAX_MAC_HDR_LEN	127
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index 26d1a7253cf3..e444ebfe77fa 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -10617,8 +10617,7 @@ static int ixgbe_ndo_fdb_add(struct ndmsg *ndm, struct nlattr *tb[],
 			return -ENOMEM;
 	}
 
-	return ndo_dflt_fdb_add(ndm, tb, parms->dev, parms->addr,
-				parms->vid, parms->flags);
+	return ndo_dflt_fdb_add(ndm, tb, parms);
 }
 
 /**
diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
index 85017de2161b..6c48cdaf25c0 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
@@ -373,8 +373,7 @@ static int qlcnic_fdb_del(struct ndmsg *ndm, struct nlattr *tb[],
 	int err = -EOPNOTSUPP;
 
 	if (!adapter->fdb_mac_learn)
-		return ndo_dflt_fdb_del(ndm, tb, parms->dev, parms->addr,
-					parms->vid);
+		return ndo_dflt_fdb_del(ndm, tb, parms);
 
 	if ((adapter->flags & QLCNIC_ESWITCH_ENABLED) ||
 	    qlcnic_sriov_check(adapter)) {
@@ -399,8 +398,7 @@ static int qlcnic_fdb_add(struct ndmsg *ndm, struct nlattr *tb[],
 	int err = 0;
 
 	if (!adapter->fdb_mac_learn)
-		return ndo_dflt_fdb_add(ndm, tb, parms->dev, parms->addr,
-					parms->vid, parms->flags);
+		return ndo_dflt_fdb_add(ndm, tb, parms);
 
 	if (!(adapter->flags & QLCNIC_ESWITCH_ENABLED) &&
 	    !qlcnic_sriov_check(adapter)) {
diff --git a/include/linux/rtnetlink.h b/include/linux/rtnetlink.h
index a54ec40d095c..e963b43bce76 100644
--- a/include/linux/rtnetlink.h
+++ b/include/linux/rtnetlink.h
@@ -211,15 +211,10 @@ extern int ndo_dflt_fdb_dump(struct sk_buff *skb,
 			     int *idx);
 extern int ndo_dflt_fdb_add(struct ndmsg *ndm,
 			    struct nlattr *tb[],
-			    struct net_device *dev,
-			    const unsigned char *addr,
-			    u16 vid,
-			    u16 flags);
+			    const struct ndo_fdb_parms *parms);
 extern int ndo_dflt_fdb_del(struct ndmsg *ndm,
 			    struct nlattr *tb[],
-			    struct net_device *dev,
-			    const unsigned char *addr,
-			    u16 vid);
+			    const struct ndo_fdb_parms *parms);
 
 extern int ndo_dflt_bridge_getlink(struct sk_buff *skb, u32 pid, u32 seq,
 				   struct net_device *dev, u16 mode,
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index b1649f1cb33a..e7d683952838 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4749,9 +4749,7 @@ static void rtnl_fdb_notify(struct net_device *dev, u8 *addr, u16 vid, int type,
  */
 int ndo_dflt_fdb_add(struct ndmsg *ndm,
 		     struct nlattr *tb[],
-		     struct net_device *dev,
-		     const unsigned char *addr, u16 vid,
-		     u16 flags)
+		     const struct ndo_fdb_parms *parms)
 {
 	int err = -EINVAL;
 
@@ -4759,27 +4757,28 @@ int ndo_dflt_fdb_add(struct ndmsg *ndm,
 	 * implement its own handler for this.
 	 */
 	if (ndm->ndm_state && !(ndm->ndm_state & NUD_PERMANENT)) {
-		netdev_info(dev, "default FDB implementation only supports local addresses\n");
+		netdev_info(parms->dev, "default FDB implementation only supports local addresses\n");
 		return err;
 	}
 
 	if (tb[NDA_FLAGS_EXT]) {
-		netdev_info(dev, "invalid flags given to default FDB implementation\n");
+		netdev_info(parms->dev, "invalid flags given to default FDB implementation\n");
 		return err;
 	}
 
-	if (vid) {
-		netdev_info(dev, "vlans aren't supported yet for dev_uc|mc_add()\n");
+	if (parms->vid) {
+		netdev_info(parms->dev, "vlans aren't supported yet for dev_uc|mc_add()\n");
 		return err;
 	}
 
-	if (is_unicast_ether_addr(addr) || is_link_local_ether_addr(addr))
-		err = dev_uc_add_excl(dev, addr);
-	else if (is_multicast_ether_addr(addr))
-		err = dev_mc_add_excl(dev, addr);
+	if (is_unicast_ether_addr(parms->addr) ||
+	    is_link_local_ether_addr(parms->addr))
+		err = dev_uc_add_excl(parms->dev, parms->addr);
+	else if (is_multicast_ether_addr(parms->addr))
+		err = dev_mc_add_excl(parms->dev, parms->addr);
 
 	/* Only return duplicate errors if NLM_F_EXCL is set */
-	if (err == -EEXIST && !(flags & NLM_F_EXCL))
+	if (err == -EEXIST && !(parms->flags & NLM_F_EXCL))
 		err = 0;
 
 	return err;
@@ -4884,8 +4883,7 @@ static int rtnl_fdb_add(struct sk_buff *skb, struct nlmsghdr *nlh,
 			err = dev->netdev_ops->ndo_fdb_add(ndm, tb, &parms,
 							   &notified, extack);
 		else
-			err = ndo_dflt_fdb_add(ndm, tb, dev, addr, vid,
-					       nlh->nlmsg_flags);
+			err = ndo_dflt_fdb_add(ndm, tb, &parms);
 
 		if (!err && !notified) {
 			rtnl_fdb_notify(dev, addr, vid, RTM_NEWNEIGH,
@@ -4902,8 +4900,7 @@ static int rtnl_fdb_add(struct sk_buff *skb, struct nlmsghdr *nlh,
  */
 int ndo_dflt_fdb_del(struct ndmsg *ndm,
 		     struct nlattr *tb[],
-		     struct net_device *dev,
-		     const unsigned char *addr, u16 vid)
+		     const struct ndo_fdb_parms *parms)
 {
 	int err = -EINVAL;
 
@@ -4911,14 +4908,15 @@ int ndo_dflt_fdb_del(struct ndmsg *ndm,
 	 * implement its own handler for this.
 	 */
 	if (!(ndm->ndm_state & NUD_PERMANENT)) {
-		netdev_info(dev, "default FDB implementation only supports local addresses\n");
+		netdev_info(parms->dev, "default FDB implementation only supports local addresses\n");
 		return err;
 	}
 
-	if (is_unicast_ether_addr(addr) || is_link_local_ether_addr(addr))
-		err = dev_uc_del(dev, addr);
-	else if (is_multicast_ether_addr(addr))
-		err = dev_mc_del(dev, addr);
+	if (is_unicast_ether_addr(parms->addr) ||
+	    is_link_local_ether_addr(parms->addr))
+		err = dev_uc_del(parms->dev, parms->addr);
+	else if (is_multicast_ether_addr(parms->addr))
+		err = dev_mc_del(parms->dev, parms->addr);
 
 	return err;
 }
@@ -5019,7 +5017,7 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 				err = ops->ndo_fdb_del(ndm, tb, &parms,
 						       &notified, extack);
 			else
-				err = ndo_dflt_fdb_del(ndm, tb, dev, addr, vid);
+				err = ndo_dflt_fdb_del(ndm, tb, &parms);
 		} else {
 			/* in case err was cleared by NTF_MASTER call */
 			err = -EOPNOTSUPP;
-- 
2.56.1

