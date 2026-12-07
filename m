Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7485F606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wqQFeocK;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M3RAEc/P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54B8180EBA;
	Mon,  7 Dec 2026 10:21:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id afpgY0QkLy4V; Mon,  7 Dec 2026 10:21:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77AC780F4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796638879;
	b=CdGcszNbyOVy72Red4z1hIcVo+DoH58V1VR+9sO+yWZTmxD4p6uXvcU8tOoGWEyn8Doh
	 CjYfVuqlAz5OqL8+Qv4zdlQA+3uP/trfJ1FSCm5QS21Tc66Cjj2w/Dn2+2yqtooV+NUBM
	 klH6J62A4vXBG0TgDJxB2OiYC48t9P7jlQl9POJRo/0Du6vuWu0v8LAufQ+wZ+0nnjH8u
	 eqPb3O6bIdGGLRLK83kCdVEY3tTqLg6WzsYbJAer/5Xg6p4GkS4fKROTpQK4uPqGmgtQ3
	 VKUC+nEhGfSZBXRCkIYhBuxXENUHjwyNM6Rpf+AC7zq+yYYLhPtWjI6GayclElhjEUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796638879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Tpr6GZf9OUpubQYYEBMfELGs50F12jedJx7U7yWBxZU=;
	b=SuD9Ais+HyJGH27+noUYZqGKyFkN3MjL6NbOcTF9z7whVlX3BQpGbRphqk6xqUZgow2J
	 loT3IEJDa5cbDr7tbWhGrwOra5NFGA0Mkc0Hw5oVQ80MhVY6kHnyNVcwndE65A+Pr34T9
	 V0SU6KDMh9DaJsESxaNTSr3/oGTy4mkPoIDWmsw+iT1aC4QJQTUrKMc0phKurF8YY3qEF
	 UGd29MUfM0Zk0MqgiKZci7jr63LMnrgXCW2JhO53UglGBXndrrOd5yF7nToiXBk/a2a9C
	 VuGjt07QfSxUcfloEuV3tcv/8/3xlpKKJYnbNrcUiggeVfqQPlxeVWhX1VRxT+YYeBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="M3RAEc/P";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796638879;
	bh=Tpr6GZf9OUpubQYYEBMfELGs50F12jedJx7U7yWBxZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wqQFeocKsDhZ/6QcZKdnx+4+/0I/86MDjdzLgQH+KOSbHGlgDS+Vr8oEA6dSgHIyd
	 Nw8e0dByKSGICWSb7LyF4afnMJATenTyYxKbEXtrO7BJhcEO5WE7TN6batedgjaN5o
	 f88aHhiUaA0R0Dwhun9SxZoD1GWPX6DhomZ6ZwQnfn7VVv2WlZOwSxnOgCwpFZ2GHn
	 h1bUFQK/DbNcYnboKLpAYjYU7C8z1W3VrgfgEwIIJBYajFxhFNrtkl4ntvE9K/vukQ
	 AOQGKVXCExP+S76GWSeiYR35pnmxG4kEYbEoMCDBvPP1gHDDr8tLqnYYIWPDwIFr7y
	 pt1PpdBKN6xwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 77AC780F4C;
	Mon,  7 Dec 2026 10:21:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D93EE95F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:21:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CAFAF80F58
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:21:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rjBVzMhQ0Tyo for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 10:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B069280EBA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=M3RAEc/P
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B069280EBA
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796638876;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Tpr6GZf9OUpubQYYEBMfELGs50F12jedJx7U7yWBxZU=;
 b=M3RAEc/PJNe9Po2USXXjmBK+s8+y5i9mCDaHZT85YMUcB4BRaqwZbYjNbPM4W6nw7cUBbe
 X1UU0rtVDGkuUx5suqqfzy5Axk6rcfgNwlLjw6ELCQmT7VCnVr0Lqlf9MsvQ8SP2O6Nl3p
 PmA3ZAuib5CkcZc7a7URYaYy1lNO8xI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-663-1rDxCQbjNUmA3YnSTFIzYg-1; Mon,
 7 Dec 2026 10:21:09 +0000
X-MC-Unique: 1rDxCQbjNUmA3YnSTFIzYg-1
X-Mimecast-MFC-AGG-ID: 1rDxCQbjNUmA3YnSTFIzYg_1796638866
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CFC1E1944D1F; Mon,  7 Dec 2026 10:21:05 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4F5E81801A7C; Mon,  7 Dec 2026 10:20:59 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Henry Tieman <henry.w.tieman@intel.com>,
 Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Preethi Banala <preethi.banala@intel.com>,
 Kiran Patil <kiran.patil@intel.com>, Dan Nowlin <dan.nowlin@intel.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>,
 Ivan Vecera <ivecera@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v2 04/10] ice: restore the default XPS map after a netdev
 TC change
Date: Mon,  7 Dec 2026 11:20:21 +0100
Message-ID: <20261207102028.1027184-5-poros@redhat.com>
In-Reply-To: <20261207102028.1027184-1-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: TuvYtUoJgZl3pS6P-hUwb9srii3AGTpQ75E21EUiLKk_1796638866
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_cfg_xps_tx_ring() programs the default XPS map only once per ring,
guarded by ICE_TX_XPS_INIT_DONE. netdev_reset_tc() and
netdev_set_num_tc() drop all XPS maps of the device, but the bit is never
cleared, so the default map is not programmed again.

Since commit 122045ca7704 ("ice: config netdev tc before setting queues
number") ice_vsi_open() calls ice_vsi_cfg_netdev_tc() after the Tx
queues have been configured, so the map is wiped right after it was
written on every open and stays empty:

  # cat /sys/class/net/enp4s0f0np0/queues/tx-*/xps_cpus
  0000
  0000
  ...

A DCB reconfiguration ends the same way through ice_vsi_cfg_tc().

Clear ICE_TX_XPS_INIT_DONE in ice_vsi_cfg_netdev_tc(), which resets the
netdev TC state, and configure the netdev TCs in ice_vsi_open() before
the Tx queues so the default map is applied after the reset, not before
it.

i40e fixed the same stale bit in commit 82e0572b2302 ("i40e: Fix not
setting default xps_cpus after reset").

Fixes: 122045ca7704 ("ice: config netdev tc before setting queues number")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
---
v2:
- repost directly to netdev, no functional change
- dropped the Assisted-by tag, the process documentation no longer asks
  for it

v1: https://lore.kernel.org/all/20261002130752.2597259-5-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_lib.c  | 6 ++++++
 drivers/net/ethernet/intel/ice/ice_main.c | 6 +++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 910951a1795024..c54b87e2ce4706 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -3267,6 +3267,12 @@ void ice_vsi_cfg_netdev_tc(struct ice_vsi *vsi, u8 ena_tc)
 	if (vsi->type == ICE_VSI_CHNL)
 		return;
 
+	if (vsi->tx_rings)
+		ice_for_each_txq(vsi, i)
+			if (vsi->tx_rings[i])
+				clear_bit(ICE_TX_XPS_INIT_DONE,
+					  vsi->tx_rings[i]->xps_state);
+
 	if (!ena_tc) {
 		netdev_reset_tc(netdev);
 		return;
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 2857f83fc5ef71..d06bd5f28509fa 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7499,6 +7499,9 @@ int ice_vsi_open(struct ice_vsi *vsi)
 	if (err)
 		goto err_setup_rx;
 
+	if (bitmap_empty(pf->txtime_txqs, pf->max_pf_txqs))
+		ice_vsi_cfg_netdev_tc(vsi, vsi->tc_cfg.ena_tc);
+
 	err = ice_vsi_cfg_lan(vsi);
 	if (err)
 		goto err_stop_tx;
@@ -7509,9 +7512,6 @@ int ice_vsi_open(struct ice_vsi *vsi)
 	if (err)
 		goto err_stop_tx;
 
-	if (bitmap_empty(pf->txtime_txqs, pf->max_pf_txqs))
-		ice_vsi_cfg_netdev_tc(vsi, vsi->tc_cfg.ena_tc);
-
 	if (vsi->type == ICE_VSI_PF || vsi->type == ICE_VSI_SF) {
 		/* Notify the stack of the actual queue counts. */
 		err = netif_set_real_num_tx_queues(vsi->netdev, vsi->num_txq);
-- 
2.56.1

