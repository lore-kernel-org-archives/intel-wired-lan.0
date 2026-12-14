Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FD1606A330
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=63s4Jwrd;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=er8tAXWy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D03860649;
	Mon, 14 Dec 2026 08:29:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VjXzlmhIAY9E; Mon, 14 Dec 2026 08:29:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6987C60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797236943;
	b=eNkogIDidThtshNckW68K5X3wudpLFlYe0FQoPfgiQjtnom/QK2+l6wOC3wBtVYjk6Vm
	 nId2WMvcjkvnA4YMtxVN7Phj60V8kL7jbWiPnwQr/KGsGqBk5vkjsqAHABDo1FTY3donI
	 Xr7nRzWGWA9NQBhJC6NIvUaAPqQtl04aPVHtJ1RGVEgwDf3bFauagH2EEZ/t5fQNOXOUj
	 LeRBaGo8NIEQxp1JXcOuBx45Y+Dy1x/mlgzxuoEgYaSr628VbmY1JtTRmdYyRkrLCgbni
	 lNYmQ1dY1OHWOTd8P9RRHy4QmYHRWnn8tvfGSAEvOsHPu69Ln6XQierv9KNqR5NxIQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797236943;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yqxGxxwQZsbUcOgqb/NEy2B8Ld5uylR09XHBpEEUvsc=;
	b=aIxilRoxuX0oa+W2SmDPNL/K3JJQ/Kt4pj9FDXViUnCifaBRckt7quLjedUabkrT5Bj1
	 9100e2yF+PliKYFweex7ewkwPZdj2K80ALSgod2GQ5Y/zKmdQuU7AZ6AL/XGkpspFyE1t
	 86Wff35Zcj2GNggfVFIVN7mSGGUyfqhkSYkLYCIBbtc2jhGDk7ThkjTzHUCjVqHVMUptx
	 GK+Z0EVTxvA9OMxS46bc2UG6sdIGN5qDgRVXNWdMUQXwS1xbzgxAzM6STgvGuDQU53/Iz
	 /N294Iz3O3Yo+xH25qYfKM5diYhDiV3jyyERzWllMgudVukHgcPJvx9kx9AyKp1b3fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797236943;
	bh=yqxGxxwQZsbUcOgqb/NEy2B8Ld5uylR09XHBpEEUvsc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=63s4JwrdTvawoCHVyAmpjayYUgbGf/yas8GdQcvaq69cJ5+WRlSTwW+VRcnaY3wZS
	 z7nYg9FufBaCSxaU8CDCWkbdYGI702HXN334KovoMZ+n3DXgdukxpATpUqhawTVTRP
	 USyKAxz3YdMQD56p1o3GMCEVivHUwZjjE0DNJO2WY0IM5iEeIZD8tkcrbEFebc3WWN
	 azN+oACyyFPQc7bqtbYeSDryPi1LOavxCWBpi6LplpnBA5tXEYoseTpgoTIQbEJP9b
	 Xucx1txWiOw1G2PGgpigi85RjhUHP3Z1D53LqS2d5mRsL8A56zZlxf+CBNyzbcFlGW
	 y18HdmlxsQCNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6987C60640;
	Mon, 14 Dec 2026 08:29:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D77BA105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:29:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C846180DEA
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:29:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hLU8Aor62q07 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 08:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 99FCE80DE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=45.254.49.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.254.49.197;
 helo=mail-m49197.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=stu.pku.edu.cn
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn
 header.a=rsa-sha256 header.s=default header.b=er8tAXWy
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 99FCE80DE5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:28:54 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70d380219;
 Mon, 14 Dec 2026 16:28:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] ice: add the NAPI instances before registering the netdev
Date: Mon, 14 Dec 2026 16:28:49 +0800
Message-ID: <20261214082849.2496810-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273ab367a03a1kunmd9f0a0ff1901d3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTk9JVk8aSkJOQxpKH0pJT1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=er8tAXWy7/5jRXbaYTTgwChkpDtQvyK2ccYZpgytdI83eZNSeafuPcQ3Sh1A1r04ru+vcmmf4TjuF48P0mtTtn2Q3djSQVUNgUFzVYJGXw6totNQNsPmJOMHbRvLH6+5xd3BGFjfeCo9dOu3MuFfPT14mqITlxjI3RuI6aKNNtM=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=yqxGxxwQZsbUcOgqb/NEy2B8Ld5uylR09XHBpEEUvsc=;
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

ice_load() registers the netdev and only then calls ice_napi_add();
ice_sf_cfg_netdev() does the same for subfunction netdevs.  Once
register_netdev() returns, user space can open the device: ice_open()
then consumes q_vector->napi while napi->config, napi->dev and
NAPI_STATE_SCHED are still unset, which ends in a NULL dereference in
the XPS path, then in libeth, then in the napi_enable() BUG_ON.

Move ice_napi_add() ahead of register_netdev() in both paths;
free_netdev() on the failure paths releases the NAPIs again.

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 5b246e533d01 ("ice: split probe into smaller functions")
Fixes: 8f9b681adb44 ("ice: implement netdev for subfunction")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
W=1, before and after the change: no new compile warnings; the modpost
unresolved-symbol warnings from the missing LIBETH/LIBIE/PACKING/PLDMFW/
DPLL libraries are identical before and after.  The patch applies cleanly
to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.  No runtime
test was possible.

 drivers/net/ethernet/intel/ice/ice_main.c   | 4 ++--
 drivers/net/ethernet/intel/ice/ice_sf_eth.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 9644b25..d005700 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5065,6 +5065,8 @@ int ice_load(struct ice_pf *pf)
 
 	SET_NETDEV_DEVLINK_PORT(vsi->netdev, &pf->devlink_port);
 
+	ice_napi_add(vsi);
+
 	err = ice_register_netdev(vsi);
 	if (err)
 		goto err_register_netdev;
@@ -5073,8 +5075,6 @@ int ice_load(struct ice_pf *pf)
 	if (err)
 		goto err_tc_indir_block_register;
 
-	ice_napi_add(vsi);
-
 	ice_init_features(pf);
 
 	err = ice_init_rdma(pf);
diff --git a/drivers/net/ethernet/intel/ice/ice_sf_eth.c b/drivers/net/ethernet/intel/ice/ice_sf_eth.c
index a730aa3..3b39a53 100644
--- a/drivers/net/ethernet/intel/ice/ice_sf_eth.c
+++ b/drivers/net/ethernet/intel/ice/ice_sf_eth.c
@@ -60,6 +60,8 @@ static int ice_sf_cfg_netdev(struct ice_dynamic_port *dyn_port,
 	netdev->netdev_ops = &ice_sf_netdev_ops;
 	SET_NETDEV_DEVLINK_PORT(netdev, devlink_port);
 
+	ice_napi_add(vsi);
+
 	err = register_netdev(netdev);
 	if (err) {
 		free_netdev(netdev);
@@ -146,8 +148,6 @@ static int ice_sf_dev_probe(struct auxiliary_device *adev,
 		goto err_netdev_decfg;
 	}
 
-	ice_napi_add(vsi);
-
 	devl_register(devlink);
 	devl_unlock(devlink);
 
-- 
2.43.0

