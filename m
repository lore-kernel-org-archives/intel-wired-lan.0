Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1335A60A2600
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FLznEV3p;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BgwzlH2Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 846E4605AC;
	Thu, 10 Dec 2026 15:17:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PI4yU5oIhttE; Thu, 10 Dec 2026 15:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5862560A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915864;
	b=r2qXjgOQQt0fnJaK/ysIKkC13fHlew32PTkhbF5IApgyCS8QrNqwVupCWn6L7gNIeeu7
	 0+6rEwaxV9Wv34KnvG6XnoLazPjYAoSlLcmnSvELB3vGgvmJarzqdR/Wlfqvoth5lFYjk
	 x7TPf+JlgTjjsQ+D+nGufeiNoXOlCMWXzQTJC6SELy+fe33M4dQxCPnZOewiUgD7JyrBw
	 1R40TY5XM8nZeeNugLgePMhj6RfDE2vIeh6IQXcpOFZX3PNEfuS3NKJSRCJjqqUm43CM6
	 AnkVKWiIOMSmdzZsjUZ0lk5U1GMsiTVZnH5YzdlKa5J/xvSw8njXeMFqQmIvQE9B9Jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=DmGej0iJK7qAnleOEMtWhLaWxbkz72d8uJyJZy9pOTU=;
	b=hNiHOXpHPwWYFO4rSCxgeLgdpNZPoNvhRHenC2FgU5C8YHX6pUohYSVUQheaUcI3J1RH
	 8Nrhej4QREGzm0QvXHGUY39Zikfpg4jEOzRmEbHHZHqGYjIru7FJAvBvB6DrfmHSxC+xA
	 C2Zl1JSBBriTXwIG+CttZbKwxbCf3OX7OT1Du/IRg/EidCCuQIE240RDeSNV7tAMtVez+
	 Pq9wv72QDxt+c+SpGty8hTqWKwIJ048zxVg1KDlOydhj03fUaVI5Cjby1P4NJ27TZgxgm
	 9mLdW8+hfFlWgXV311byufocGgPz366Yfg/hxvTGu5EMaCOc/FjB2/X2qNt0SE/p96g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796915864;
	bh=DmGej0iJK7qAnleOEMtWhLaWxbkz72d8uJyJZy9pOTU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FLznEV3pgLv8SCSDzCy/UAjtMbr0irWoR7fjP6pNA2J+zMW0Xl3Ck7F4RaD3WP5Wu
	 xkS7uVui1dBnKiTLThjRQACTpsRvUFKfCqSqTc/IQH0MxeOFzfvjEKg3e/CAl+uICb
	 Qbnpr3vb4NzRToc2GwtyhiOlqUPopGrCS/iBnPctERmdLtno6kDqEpKVGipLKWHeQl
	 0Ii7WreZkg23xmxpMhyPwFM3Eab+AxJWOXzcN+182yHKfccRcFQaP20Rd45uik94+c
	 tr6VKxtQbzbl/VNspdAglYqlNXIag2qE+BBHeEZ2bw2R+iMBLshNLrWWXe1p6DKHqY
	 bKvanwmXk1I8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5862560A58;
	Thu, 10 Dec 2026 15:17:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 65B84426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:17:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4815080D43
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FmZJfqQl6zwY for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:17:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6981980D35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=45.254.49.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.254.49.197;
 helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mail.sdu.edu.cn
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn
 header.a=rsa-sha256 header.s=default header.b=BgwzlH2Z
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6981980D35
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:17:38 +0000 (UTC)
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7079ad4a2;
 Thu, 10 Dec 2026 23:17:31 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: anthony.l.nguyen@intel.com
Cc: przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 alice.michael@intel.com, piotr.marczak@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net] i40e: Fix potential VSI array leak during recovery setup
Date: Thu, 10 Dec 2026 23:17:30 +0800
Message-ID: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26087f21603a1kunm32992a449a583
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGkNKVhhOS00eHx0dHx9DTVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
 NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=BgwzlH2ZAvkQB3SEfL1YRc9TkHOzUTVnHPBn5rV4hDyekaE9gUvF4cgxZ2qKy+60B+blluRVNuZ1KOebc/xm4kUK6+CWzpG3cMpw3dQokAu8yTCz6vh08cvum1ppUGHIDC4LXbZrCzvxijPrqQadVB5/kgXU3k6gHY674frWH/k=;
 s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1; 
 bh=DmGej0iJK7qAnleOEMtWhLaWxbkz72d8uJyJZy9pOTU=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recovery-mode setup allocates the VSI pointer array separately from the
PF. Its error path frees the PF without freeing that array, including
when the following VSI allocation fails.

Free the array before releasing the PF on setup failure.

This issue was found by our static analysis tool under development.

Fixes: 4ff0ee1af016 ("i40e: Introduce recovery mode support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 0cd0e5597c90..7de97d747fd1 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -15493,6 +15493,7 @@ static int i40e_init_recovery_mode(struct i40e_pf *pf, struct i40e_hw *hw)
 	iounmap(hw->hw_addr);
 	pci_release_mem_regions(pf->pdev);
 	pci_disable_device(pf->pdev);
+	kfree(pf->vsi);
 	i40e_free_pf(pf);
 
 	return err;

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
