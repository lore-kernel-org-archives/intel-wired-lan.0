Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D22B606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 08:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cpRYOg1s;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=T4Z11D4P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05B0340A8D;
	Thu,  3 Dec 2026 08:14:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNboJ1lA1XPL; Thu,  3 Dec 2026 08:14:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E38B40A71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796285646;
	b=WXisGDQxG3Sf6vxZHOkhQ73gqAjkoFxQ9nssLMUuaV+nHqsTyneHLNnC9X6wRGZqbE4p
	 6LCFLLbxNplCmaQR9twckwjMSKrnMjCT13bSBNVC1kBWC7LusA9/tr4G8NXNmGV5EzoYC
	 I73DnSxi1w/SqATwNbxJC2n/ooS4J44ovv7n0kz2i9fvaKiI9z51kjSAqK1F3q7HY+o6w
	 BBqW1sAPZzQAH7aQKY99QPAQHtErKNFMTTnVMFQd9RMbwhqgBaTQDpKcsBL73oaVhwKRf
	 iAowri0XkR5n6jocroyYdAsMp2g4MyVn+ohHtCo7a6KOC+TRuiLMHF0phQpSpIjNsyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796285646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MD-Sfrom:
	 X-MD-SrcIP:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:DKIM-Signature:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UHvep8DA+U/KX76so6Q+hgxyHpf8uuln3BFv9MXZ0Bo=;
	b=iUtTU4HsRJSLQz5a+rGCYIJDNhTEHzRUcg29NNxuwH6sQ5NHSoXR9Kd5/NDxk7DC9kPu
	 yENgYHfJqdsuyIDjOeN5Ec5bW6kEisYbNlS1Alt+xD0bc/yHKffRTnsMz3WQX0S989nE/
	 9WQynIZul14koD5S6Ahg2TDaO+gMiZ1/+7bFWXFYoNdIDtkdtV4IHvSdy5hRBfXfDBTLg
	 DrId7gXVoB/c5OskavoCVZ0kC0E+7sce0sdXSTCGhcz15x+PXJvhLepVjYpttGr+zyYZP
	 U4ZT+gFEhCdZ/jYSwjtXftb2yYXq1XfAyv6e0jqYvfZw8xNsLhWgl4bdO5CY4/pdwpA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796285646;
	bh=UHvep8DA+U/KX76so6Q+hgxyHpf8uuln3BFv9MXZ0Bo=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cpRYOg1shh7xm3TeATlyQuNJHD1RMf/GmIZbHRNPgVgDsBfq0d/GFMj75znyXwvsA
	 H+qyUXh0Qs6yksWESJYOeXm4Zw5LSnnllhzgdK112q0BxaPKw399ZBFAgql3+ZFu0m
	 KnCMCqSORTGefWXm0fXt6sSVao6jHDTcXH78PQXEGlWXn8q4DCrORCO8I1qRIJYRKC
	 ZZprhhA8FbWGDFdtXl5tblAQGwZJ2EoZ4cVOik5HolWPk1aZEMNeGG92E62wKsP/NJ
	 MHleCPjqhm9d99ybWMgXAj0qrnlmAnYOcleI3yuVm3oYCYyIoUReKHAzNqnmRDCyDH
	 tloqUgqs0dnWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E38B40A71;
	Thu,  3 Dec 2026 08:14:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ED750158
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:14:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DF87B613D5
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vgaL8OnaNpd8 for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 08:14:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF2796158C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=180.76.5.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=180.76.5.236;
 helo=outbound.baidu.com; envelope-from=prvs=md1791e1ce3b=lirongqing@baidu.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=baidu.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256
 header.s=selector1 header.b=T4Z11D4P
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
 by smtp3.osuosl.org (Postfix) with SMTP id EF2796158C
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:13:53 +0000 (UTC)
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
 <david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
 <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH,net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Thu, 3 Dec 2026 16:13:38 +0800
Message-ID: <20261203081338.2175-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc4.internal.baidu.com (172.31.50.48) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
 s=selector1; t=1796285628;
 bh=UHvep8DA+U/KX76so6Q+hgxyHpf8uuln3BFv9MXZ0Bo=;
 h=From:To:CC:Subject:Date:Message-ID:Content-Type;
 b=T4Z11D4PCl10p/cc/K7SISmIdlLCoZURv4ZFufLKowT+pbRiUXxJfL5h/FLDcFRwy
 R0NchZgB4a8cnIeYUBKG0VNpf4EIHqTxW63QNt8znsGDLFr2mmr0X45allcLdK1u2F
 H9YbHLbmQDP/PW/VtuGJM/bbMaqZgaB9Ixt9ZtpgHWjwXDTu5AEuBeoCAU5RiY6uTp
 snSKZbnupxrFWMaUZj+1xzzVd0mifklpdDSln3Fqqu6hzX2/i8doXlXOx7C0/MEVKn
 DwEXyhIfDpCGQ7J6nurm9clVJ3JDOA4Y9AAuTGn6QszmVU/hLxbt/sitNvSogDlqWe
 j8HQqwm3RO/Zg==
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Li RongQing <lirongqing@baidu.com>

ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
When rebuilding on a primary interface, ndlist.node is never initialized
and the cleanup path walks uninitialized stack memory, passing bogus
pointers to kfree().

Keep ndlist local to the block that actually needs it and build, use and
destroy it there. This removes the need to initialize a list head that
the primary path never touches.

Found by code review and compile-tested only

Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
Diff with v1: move ndlist to the needed block

 drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index 08a17de..8f78380 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2699,7 +2699,6 @@ void ice_deinit_lag(struct ice_pf *pf)
  */
 void ice_lag_rebuild(struct ice_pf *pf)
 {
-	struct ice_lag_netdev_list ndlist;
 	struct ice_lag *lag, *prim_lag;
 	u8 act_port, loc_port;
 
@@ -2712,8 +2711,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
 	if (lag->primary) {
 		prim_lag = lag;
 	} else {
+		struct ice_lag_netdev_list ndlist;
+
 		ice_lag_build_netdev_list(lag, &ndlist);
 		prim_lag = ice_lag_find_primary(lag);
+		ice_lag_destroy_netdev_list(lag, &ndlist);
 	}
 
 	if (!prim_lag) {
@@ -2746,7 +2748,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
 
 	ice_clear_rdma_cap(pf);
 lag_rebuild_out:
-	ice_lag_destroy_netdev_list(lag, &ndlist);
 	mutex_unlock(&pf->lag_mutex);
 }
 
-- 
2.9.4

