Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175E7606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 03:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1uqe0Zyf;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=MtdkJtR9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDEE085BB2;
	Thu,  3 Dec 2026 03:54:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vg5BZoTsUMOV; Thu,  3 Dec 2026 03:54:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E212A85A25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796270050;
	b=ay8fRDoqO/Qbw6j8aFz+OjLnhHSsBM/uXIkqbqeKn14MaFmvfq1qpIY/DNHyBir38nbQ
	 u8//uen7DMYEBun2dVatsQQUjUYHHB4cCfkfjxjljVNj44Y+rNQdaXDNPEeDFfRjNO+lP
	 LRaflMex9aUvtmRQeQ1K8foNqw8Arb9L5MUfyrvSoKTotmdTt8feIiXcH7kWayONi22Up
	 TzVtAepmViNvYn8b6+nItmDOGFZ7Si8zOJ+zuqu3amOfWrvyRYSXpxBWOQbSPrkgGWqPc
	 phcBWWW4X8NKA5gzJNB6BOuRe62BuiaS3/p8m9cU9enVWXsQb8g4jfltLfkIwCY6c8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796270050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lqxlcBL3rMYFTHbVqdLS2sLLxPyygMMBFJ7+59I8WJY=;
	b=WfYWSZCeB/Hl255FgJ9axPOSF0bVl77hCr3F016IJOzBMcRpdT4ZVWIc9jcbqEEWm52o
	 zj1Ycs271bt2i3m5dE+BhQqwthJfwFkaixA+NMwc967QGUXeFpcNVRCggH7ZEx4HtuMC1
	 CRaUUuNdLtBsr67/yuWL5it72m9vIFZN4ihQSb3tDczB5OzkqNmeirql3AmfzKHtyy+55
	 FaEYdoCsVEnty7AoI2hIVoKiWLwN03mjAmpMMQJZ7cwPJLO+dIbFZplaCdAYydrIPDj1M
	 uNkzuEzB67sKCxV7tiI+8tqA1aeUAj0g3PnHJiUy8dEnZ9OTJXM1dZ9MYBxqYtvqoGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796270049;
	bh=lqxlcBL3rMYFTHbVqdLS2sLLxPyygMMBFJ7+59I8WJY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=1uqe0Zyf3CXQUYoqFInt7Jgy17w/88dINHmlgm/j9q/tnf3AIFFDZZzInZ93paO4Y
	 4/u+vtIvDO32UoE2BTYXSt5a88t8O44AgMcfo1iCH48CX8sDha8no5x+hHt5dHdrcY
	 xXI6qsP6UoniozYvrMd9N+hkDDfMvJITmwkHv3FqogII/YYrLVEEQ7YRTEClQTBuL8
	 rr1EMKWw2T1iaun0xQ1ibTvMF0u4gpKdZYQ4sda/3mjhrZnkXc4NRl1qK2ajBHn6W4
	 3/R2ObbY5QL/Skls6vzIOnur29s3CnAv9zt0BDPD67afsBcUhU9qwNi577THHAd/oo
	 DgsVzMMq9DEag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E212A85A25;
	Thu,  3 Dec 2026 03:54:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C0AA3DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2D8C040AA5
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GpZUmdFQGvKp for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 03:54:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BA0440A4C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=aaron.ma@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=MtdkJtR9
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2BA0440A4C
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:05 +0000 (UTC)
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C24E63F7C4
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796270042;
 bh=lqxlcBL3rMYFTHbVqdLS2sLLxPyygMMBFJ7+59I8WJY=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=MtdkJtR9u46G2y2ds5c40TdYNUPvAHIUk9wUQiPV+TJiVeDIANJ4baDzwHFDqBylp
 82zVePlkGC3yLN9ypp1XnV2XqPUSLE5JL3PSSNIXHftIgdMM9bp8oZli7oMUqEjrEd
 jLAPGgXJjnJ1+2IJajMy5k3LgX02HcNWr2qOuyBOIJ0zq48UHsCSBSpTMqNH8YlIcY
 7GBR0CCoPqsms++ZAR/MdHe1eaUM4GFVb7V9VD5wnMpiHb6BcRwzJritwY9s5znSuH
 +v17p9tQKG+TEh1yrYliXv+tHEEhjbyzcOWI/+qmsMBqYRiV2ZZr3+wgWyE0lrjvQO
 j1WpVRxCICZhX5Ze6PIhCHM8dTY8DU/uYa11dicFlwvXZ4AUOI79msWuBeoOWMq33g
 3a/ugktPj7WQ67x8a9avSoha6+OLp4f7VoBmNzTHSVBev+OrXCUgA5j2q8tOFCv4mQ
 h8BZ035L8uhfNxtRlsck9oAt20o8a6Qia2ItNYsPhj4LGX/4Lhb7t/Efa6678FMAbi
 E/chk036eMNLs/SwKeB8i42oCwrtRXu2UsVJVQ8rBxUjGgMzuM2KCYoBsRRsIJjHBM
 C4j37DkSR79s1BdZTN0l9bHqroeyLRwThj7fVheqEADbyZ/qLDuaTvLrmkZLPOayd7
 0xte40cePsny+DqwLsMKMcy0=
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-5c161813a6fso4938478e87.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 19:54:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796270042; x=1796874842;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lqxlcBL3rMYFTHbVqdLS2sLLxPyygMMBFJ7+59I8WJY=;
 b=EMjBIghF1gZMSvopEJpqZ1ilHbyN0WTWkGaJj0NK2gsoW21/vOUNqMMxFIgy0Eq55h
 VAP0FdNuIfxva1hO76q4AFE7s9XLHVE2ij3GM/ua2Ynq/lSwt1sP8IMVxhNIwyxTib//
 e4c4GwvlNDNKk/cMaHylR9R9VTkKNlO60LXia5+H58fsGrdwB7gVvbymRk8Z1+Gr77OP
 BXr8HRLrpYZt8I9DRd3TZDP5UeVQXNWZYZ01ac3aBYe8E1mOwxjJs9lSddzG5QJ/818a
 Q8pFADgkuVnsZtKliMXyIP2AcjvMyn9XssEYaDiXAA7ESMuhW668wBSiD728D/MDKpy0
 j8DA==
X-Forwarded-Encrypted: i=1;
 AL+hErFSK8VrJvcNhWx+N+iaitjq2yUcjOFEvs9KmLr9VRk8IpAgVQ0epmjVYT7xTUicNbLBANVpyllPLVXllGyDj7k=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+R1T2ZMQytc8u7UJFFCQahCcuLkBz3M/R9mO8jRYs9tb0KEsFi
 bk4ovmTkbYrBqfLoAUSXckk7p/9z4QN7i1w7MaFqmG8r6ZVyUMT8xICuWAQttHIU1GKYcKdF8o6
 fhipWG2p5mx0NlsL//kpU49ygOITdKArc8FdlQd6JiY3HqP+tAiJ9Q61T0rxctYiJZkoEk4JzWd
 oqvA864A8LEng=
X-Gm-Gg: AZFdTZf+SJkfg2APHGESJnK1KSDk7t9/Ps+3nlMpcGDeyUQxiWW18J6gEgzkPo24/uP
 hDSrxYicbs10abyZ1udO3E95Yi7siuaq/oWm/AhAAeEAAEmQwE3hm20JnpuZNxqDq7gGH6eM2hu
 Y7qKFR9nMevQtKOvOFLL4lkoNjv0ZmMZBWQyYKZjYbthJqY7p1kZ2sytRBRxmq2AXx6CaP2zG2+
 jCga46MaNGXVorbtrvp7j1Qc4rblMg9HwLarvKsgF10d9BhiulWfAEwxU3y/IRyp54Cp86cYaWI
 EvImO2C/LksjloStG3PjW62eWdDn6qvsBsXKtB9//JwpL5oeJIKSH5WOAnVosnzccELqTdWjKaO
 Z7S3+0XWs/6FGQiBLf9tEJe4WMhrYLFpTcHKsie9TamSETF4L9D5z2Q0/BAzt1lF4T6ZGTjI7As
 z7DPE/3z8Qqwmw/OyyeUlQPIujyDLsUL8dp0vqp9jFwiFlIlVcYY5T1fCfpHwkW4yCgV4GZrd+L
 YydJnMmODU8EIe3Azp5WbM0vj1vNAbJUPXP0b7zmRpDP1nx4j6Uoh6ZO8R25l1lx2MhjnOOhF8c
 B0xM3CGx4JvOXw==
X-Received: by 2002:a05:6512:110e:b0:5c3:3afc:7f70 with SMTP id
 2adb3069b0e04-5c33afc8192mr7222747e87.58.1796270042022; 
 Wed, 02 Dec 2026 19:54:02 -0800 (PST)
X-Received: by 2002:a05:6512:110e:b0:5c3:3afc:7f70 with SMTP id
 2adb3069b0e04-5c33afc8192mr7222732e87.58.1796270041547; 
 Wed, 02 Dec 2026 19:54:01 -0800 (PST)
Received: from u-ThinkPad-X1-Extreme-Gen-4i ([103.155.100.1])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd080528sm10087417e87.83.2026.12.02.19.53.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 19:54:00 -0800 (PST)
From: Aaron Ma <aaron.ma@canonical.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Cc: Henry Tieman <henry.w.tieman@intel.com>, intel-wired-lan@lists.osuosl.org
Subject: [PATCH net v3 1/2] ice: restore DDP state during PFR recovery
Date: Thu,  3 Dec 2026 11:53:19 +0800
Message-ID: <20261203035320.187412-1-aaron.ma@canonical.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

During system suspend and resume, affected adapters lose firmware DDP,
DVM, and UDP tunnel state, while PFR recovery only rebuilds software
tables and runs concurrently across PFs of the same adapter:

  ice 0000:04:00.0: Update pkg failed: err -5
  ice 0000:04:00.0: package load failed, -12
  ice 0000:04:00.0: Rebuild failed, unload and reload driver

This was reproduced during suspend/resume testing on Intel E810-XXV-2
(8086:159b) and E835-CC (8086:124a) adapters.

Serialize PF configuration clearing, package reload, and PFR UDP tunnel
replay per adapter in ice_rebuild(). On PFR, reload the cached package
without rescanning hints, restore DVM mode and default recipes, and
reprogram offloaded UDP tunnel ports under rtnl_lock(). Release the
adapter reference after stopping the service task in probe error unwind
and driver removal, found by code inspection.

Fixes: 462acf6aca85 ("ice: Enable DDP package download")
Signed-off-by: Aaron Ma <aaron.ma@canonical.com>
---
v2 -> v3:
- Scope rebuild_lock around ice_clear_pf_cfg(), DDP reload, and PFR UDP
  tunnel replay inside ice_rebuild(), clearing PF config first.
- Defer ice_adapter_put() until after ice_deinit_dev() in ice_probe() and
  ice_remove() instead of stopping the service task early.
- Preserve cached package hints on reload, clear cached tunnel ports under
  hw->tnl_lock, and replay UDP tunnel ports via udp_tunnel_nic_reset_ntf()
  under rtnl_lock().
- Restore DVM port parameters and default recipes when needed, skipping
  firmware writes for matching recipes, and avoid Safe Mode log on PFR
  failure.
- Drop Przemek's Reviewed-by due to substantial changes.

v1 -> v2:
- Stop service task early in ice_remove() to prevent use-after-free on
  pf->adapter if rebuild is in flight.

 drivers/net/ethernet/intel/ice/ice_adapter.c  |  2 +
 drivers/net/ethernet/intel/ice/ice_adapter.h  |  4 +
 drivers/net/ethernet/intel/ice/ice_ddp.c      | 10 ++-
 drivers/net/ethernet/intel/ice/ice_main.c     | 78 +++++++++++++++----
 drivers/net/ethernet/intel/ice/ice_switch.c   | 15 +++-
 .../net/ethernet/intel/ice/ice_vlan_mode.c    |  2 +-
 .../net/ethernet/intel/ice/ice_vlan_mode.h    |  1 +
 7 files changed, 95 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index aa2d8addae5be..9a7565a54c0fe 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -73,6 +73,7 @@ static struct ice_adapter *ice_adapter_new(struct pci_dev *pdev)
 	for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
 		mutex_init(&adapter->cpi_phy_lock[i]);
 	mutex_init(&adapter->cgu_synce_lock);
+	mutex_init(&adapter->rebuild_lock);
 	refcount_set(&adapter->refcount, 1);
 
 	spin_lock_init(&adapter->ports.lock);
@@ -87,6 +88,7 @@ static void ice_adapter_free(struct ice_adapter *adapter)
 	for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
 		mutex_destroy(&adapter->cpi_phy_lock[i]);
 	mutex_destroy(&adapter->cgu_synce_lock);
+	mutex_destroy(&adapter->rebuild_lock);
 
 	cleanup_srcu_struct(&adapter->ports.srcu);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index fd5585005d91b..18120432e1fd9 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -43,6 +43,8 @@ struct ice_port_list {
  *               Index 0 = PHY0, index 1 = PHY1. Used on E825C devices.
  * @cgu_synce_lock: Mutex serializing changes of the CGU registers R10 and R11,
  *                  which all PFs reach. Used on E825C devices.
+ * @rebuild_lock: Mutex serializing package and recipe rebuilds across PFs of
+ *                the same adapter
  * @ctrl_pf: Control PF of the adapter
  * @ports: Ports list
  * @index: 64-bit index cached for collision detection on 32bit systems
@@ -57,6 +59,8 @@ struct ice_adapter {
 	struct mutex cpi_phy_lock[ICE_E825_MAX_PHYS];
 	/* Serialize changes of the SyncE CGU registers (E825C only) */
 	struct mutex cgu_synce_lock;
+	/* Serialize package and recipe rebuilds across PFs */
+	struct mutex rebuild_lock;
 
 	struct ice_pf *ctrl_pf;
 	struct ice_port_list ports;
diff --git a/drivers/net/ethernet/intel/ice/ice_ddp.c b/drivers/net/ethernet/intel/ice/ice_ddp.c
index d50c555851fbd..bedb9362d4098 100644
--- a/drivers/net/ethernet/intel/ice/ice_ddp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ddp.c
@@ -2204,6 +2204,7 @@ enum ice_ddp_state ice_init_pkg(struct ice_hw *hw, u8 *buf, u32 len)
 	enum ice_ddp_state state;
 	struct ice_pkg_hdr *pkg;
 	struct ice_seg *seg;
+	u16 i;
 
 	if (!buf || !len)
 		return ICE_DDP_PKG_ERR;
@@ -2234,7 +2235,14 @@ enum ice_ddp_state ice_init_pkg(struct ice_hw *hw, u8 *buf, u32 len)
 		return state;
 
 	/* initialize package hints and then download package */
-	ice_init_pkg_hints(hw, seg);
+	if (hw->seg != seg) {
+		ice_init_pkg_hints(hw, seg);
+	} else {
+		mutex_lock(&hw->tnl_lock);
+		for (i = 0; i < hw->tnl.count; i++)
+			hw->tnl.tbl[i].port = 0;
+		mutex_unlock(&hw->tnl_lock);
+	}
 	state = ice_download_pkg(hw, pkg, seg);
 	if (state == ICE_DDP_PKG_ALREADY_LOADED) {
 		ice_debug(hw, ICE_DBG_INIT,
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 47c6798c97e8f..a664fbde49d17 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -4294,6 +4294,49 @@ ice_load_pkg(const struct firmware *firmware, struct ice_pf *pf)
 	set_bit(ICE_FLAG_ADV_FEATURES, pf->flags);
 }
 
+static int ice_reload_pkg_pfr(struct ice_pf *pf)
+{
+	struct device *dev = ice_pf_to_dev(pf);
+	struct ice_hw *hw = &pf->hw;
+	enum ice_ddp_state state;
+	bool dvm;
+	int err;
+
+	dvm = ice_is_dvm_ena(hw);
+	state = ice_init_pkg(hw, hw->pkg_copy, hw->pkg_size);
+	if (!ice_is_init_pkg_successful(state)) {
+		dev_err(dev, "failed to reload DDP package during PFR: %d\n",
+			state);
+		return -EIO;
+	}
+	ice_log_pkg_init(hw, state);
+
+	if (state != ICE_DDP_PKG_SUCCESS && dvm && !ice_is_dvm_ena(hw)) {
+		err = ice_aq_set_port_params(hw->port_info, true, NULL);
+		if (!err)
+			ice_post_pkg_dwnld_vlan_mode_cfg(hw);
+	}
+
+	if (dvm && !ice_is_dvm_ena(hw)) {
+		dev_err(dev, "failed to restore DVM mode during PFR\n");
+		return -EIO;
+	}
+
+	/* PFR can lose DVM recipes after system suspend when the
+	 * package itself remained loaded in firmware.
+	 */
+	if (state != ICE_DDP_PKG_SUCCESS && ice_is_dvm_ena(hw)) {
+		err = ice_dvm_update_dflt_recipes(hw);
+		if (err) {
+			dev_err(dev, "failed to restore default DVM recipes: %d\n",
+				err);
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 /**
  * ice_verify_cacheline_size - verify driver's assumption of 64 Byte cache lines
  * @pf: pointer to the PF structure
@@ -5290,11 +5333,13 @@ ice_probe(struct pci_dev *pdev, const struct pci_device_id __always_unused *ent)
 unroll_dev_init:
 	need_dev_deinit = true;
 unroll_adapter:
-	ice_adapter_put(pdev);
-unroll_hw_init:
 	ice_deinit_hw(hw);
 	if (need_dev_deinit)
 		ice_deinit_dev(pf);
+	ice_adapter_put(pdev);
+	return err;
+unroll_hw_init:
+	ice_deinit_hw(hw);
 	return err;
 }
 
@@ -5403,10 +5448,10 @@ static void ice_remove(struct pci_dev *pdev)
 	ice_setup_mc_magic_wake(pf);
 	ice_set_wake(pf);
 
-	ice_adapter_put(pdev);
 	ice_deinit_hw(&pf->hw);
 
 	ice_deinit_dev(pf);
+	ice_adapter_put(pdev);
 	ice_aq_cancel_waiting_tasks(pf);
 	set_bit(ICE_DOWN, pf->state);
 }
@@ -7682,21 +7727,28 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		goto err_init_ctrlq;
 	}
 
+	mutex_lock(&pf->adapter->rebuild_lock);
+	err = ice_clear_pf_cfg(hw);
+	if (err)
+		dev_err(dev, "clear PF configuration failed %d\n", err);
+
 	/* if DDP was previously loaded successfully */
-	if (!ice_is_safe_mode(pf)) {
-		/* reload the SW DB of filter tables */
-		if (reset_type == ICE_RESET_PFR)
-			ice_fill_blk_tbls(hw);
-		else
+	if (!err && !ice_is_safe_mode(pf)) {
+		if (reset_type == ICE_RESET_PFR) {
+			err = ice_reload_pkg_pfr(pf);
+			if (!err && vsi && vsi->netdev) {
+				rtnl_lock();
+				udp_tunnel_nic_reset_ntf(vsi->netdev);
+				rtnl_unlock();
+			}
+		} else {
 			/* Reload DDP Package after CORER/GLOBR reset */
 			ice_load_pkg(NULL, pf);
+		}
 	}
-
-	err = ice_clear_pf_cfg(hw);
-	if (err) {
-		dev_err(dev, "clear PF configuration failed %d\n", err);
+	mutex_unlock(&pf->adapter->rebuild_lock);
+	if (err)
 		goto err_init_ctrlq;
-	}
 
 	ice_clear_pxe_mode(hw);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_switch.c b/drivers/net/ethernet/intel/ice/ice_switch.c
index d873eda9af826..e6541cb8ea796 100644
--- a/drivers/net/ethernet/intel/ice/ice_switch.c
+++ b/drivers/net/ethernet/intel/ice/ice_switch.c
@@ -2066,6 +2066,7 @@ ice_update_recipe_lkup_idx(struct ice_hw *hw,
 {
 	struct ice_aqc_recipe_data_elem *rcp_list;
 	u16 num_recps = ICE_MAX_NUM_RECIPES;
+	u8 lkup_val;
 	int status;
 
 	rcp_list = kzalloc_objs(*rcp_list, num_recps);
@@ -2078,9 +2079,19 @@ ice_update_recipe_lkup_idx(struct ice_hw *hw,
 	if (status) {
 		ice_debug(hw, ICE_DBG_SW, "Failed to get recipe %d, status %d\n",
 			  params->rid, status);
-		goto error_out;
+		goto out;
 	}
 
+	lkup_val = params->fv_idx;
+	if (params->ignore_valid)
+		lkup_val |= ICE_AQ_RECIPE_LKUP_IGNORE;
+
+	if (rcp_list->content.lkup_indx[params->lkup_idx] == lkup_val &&
+	    (!params->mask_valid ||
+	     rcp_list->content.mask[params->lkup_idx] ==
+	     cpu_to_le16(params->mask)))
+		goto out;
+
 	/* only modify existing recipe's lkup_idx and mask if valid, while
 	 * leaving all other fields the same, then update the recipe firmware
 	 */
@@ -2100,7 +2111,7 @@ ice_update_recipe_lkup_idx(struct ice_hw *hw,
 			  params->mask, params->mask_valid ? "true" : "false",
 			  status);
 
-error_out:
+out:
 	kfree(rcp_list);
 	return status;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_vlan_mode.c b/drivers/net/ethernet/intel/ice/ice_vlan_mode.c
index 92c6f83a7efec..69dce2997845c 100644
--- a/drivers/net/ethernet/intel/ice/ice_vlan_mode.c
+++ b/drivers/net/ethernet/intel/ice/ice_vlan_mode.c
@@ -240,7 +240,7 @@ static struct ice_update_recipe_lkup_idx_params ice_dvm_dflt_recipes[] = {
  * ice_dvm_update_dflt_recipes - update default switch recipes in DVM
  * @hw: hardware structure used to update the recipes
  */
-static int ice_dvm_update_dflt_recipes(struct ice_hw *hw)
+int ice_dvm_update_dflt_recipes(struct ice_hw *hw)
 {
 	unsigned long i;
 
diff --git a/drivers/net/ethernet/intel/ice/ice_vlan_mode.h b/drivers/net/ethernet/intel/ice/ice_vlan_mode.h
index a0fb743d08e20..5dc705435f56a 100644
--- a/drivers/net/ethernet/intel/ice/ice_vlan_mode.h
+++ b/drivers/net/ethernet/intel/ice/ice_vlan_mode.h
@@ -8,6 +8,7 @@ struct ice_hw;
 
 bool ice_is_dvm_ena(struct ice_hw *hw);
 int ice_set_vlan_mode(struct ice_hw *hw);
+int ice_dvm_update_dflt_recipes(struct ice_hw *hw);
 void ice_post_pkg_dwnld_vlan_mode_cfg(struct ice_hw *hw);
 
 #endif /* _ICE_VLAN_MODE_H */
-- 
2.55.0

