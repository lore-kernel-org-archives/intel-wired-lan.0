Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2780606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4mi+k96O;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb9UdlZ0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D64FA80619;
	Wed,  9 Dec 2026 14:32:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cnLkxx5G1xaG; Wed,  9 Dec 2026 14:32:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1D788061A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826746;
	b=mSxVwac8WB3IEuY590rdubgZprBw775/c17it+TPyrD+VNslL8acK/5hPygw0aGrYwTi
	 LCYAl62QPqpV0Tg9moM5t32XvbFBfqlyu/oQtwE4+D7NLebJMwu7aEx/JcqM1ZR+2O0Si
	 vaWq+3cHMkWwxPG2+kDRZO2YXuiXy+AO4nJL0CrFXV3PpIzCINyVCIXRRny97/wLRP2hs
	 gH/sU15Kh+13AZsjHTWeDPzRvc/sdOvpvS6OamBCyhaQMVcPX+8AEPH0VBhe5rws5hcS+
	 SEJxvNwoQhEZj6LXrd9yEVWkEVO4NWwUBQAOtG66MvnMr3muyUKjiMPVulSCfVD226Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826746;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lyXaAzr3gkHF6LUr40XjsliYBRwnfpd+44sEhiS433Y=;
	b=jjfOi8ivsacXM23RG1wi7ovXGBk3c9P2kZwINcQnLJk5tO9oBMNBusRpoh4AcNJtU8e7
	 OykyNJdADzuuRjdyHyk94ra8sOayUa5pjFNeFoeZ8sPNaZtHSo4rLtVPkOVlL092gWjZX
	 oBxl/B9kjhkwgRWIMllDHB9yI9V2sGlfFeUELlLiYG9sA4NosQc0ia7ScvrvpZ4/FC+WO
	 aPzc0PqiVNO4Qn2o0kEI51Mb84DzJpqiJaHs01X/tvy06QBo830CqAU+X/cic/SHtROSO
	 YqyBTUjnIkCA3DPqSsmNEJgActXtyMk4ZEYSTK3pNG33HBPfv463WxQnWVVohTk1Bmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796826745;
	bh=lyXaAzr3gkHF6LUr40XjsliYBRwnfpd+44sEhiS433Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4mi+k96O6Odzxn5N9bOO8PMk5k/pUn3UEukliNiUVHdR99NIPhO07SfXZ6X4+uE1I
	 wejgbgsoLsOtOdDGM85xDLZghWbwBcHixRT9B/lx03n/OAobDSV0aexSum2xp2atZT
	 Br1dKsNrMnbJxEkAQq6ODyTvBv/KXXWgf1pFDRufM4avMqwOOfmvD+4UssdTqeTyoP
	 d1lbqx0Vq0VxgLSe2RrZ++v0GY8HpLg6mnXpnAOxk8V1WudZ7+k2Y7Ne1Rt+d88kba
	 4x5H6bUJgUShi1LIBa48mdEGrQlDmYfJNUFfuc7JVQ0YWFk1i94z8OpwtEbsLoUl7A
	 YS7fvF6Mqy3PQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1D788061A;
	Wed,  9 Dec 2026 14:32:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 29CDA317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:32:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B0B44008E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:32:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YPx8nASBiWWF for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:32:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CE96040076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=Hb9UdlZ0
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CE96040076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796826743;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lyXaAzr3gkHF6LUr40XjsliYBRwnfpd+44sEhiS433Y=;
 b=Hb9UdlZ0ngWSzXoZQwnxrIFCARK8z/C9oKBKalfL54T4uz95WSfvjOm+pkW2QwcOKe9ZIo
 vDaR2KPZjwbVsK9vKc+NMYy/Nf4HTFuJ/Z3BCLIrdNiHXEm97M3AYNOk52i42VxxevH3CF
 q7wZqxlUIWddRhqaPCrrXauR94h9BCE=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-13-p-QXKUq4MeaVObPvjWImZA-1; Wed,
 9 Dec 2026 14:32:15 +0000
X-MC-Unique: p-QXKUq4MeaVObPvjWImZA-1
X-Mimecast-MFC-AGG-ID: p-QXKUq4MeaVObPvjWImZA_1796826730
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C721318FDFED; Wed,  9 Dec 2026 14:32:09 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EC6FA1956064; Wed,  9 Dec 2026 14:32:02 +0000 (UTC)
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
Subject: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
Date: Wed,  9 Dec 2026 15:31:41 +0100
Message-ID: <20261209143152.1367868-2-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-1-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: EYtq6GGaJAs-_iUCNTHO33fxQErq1YOydE3VIi-__oI_1796826730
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
port is gone from both the boost TCAM and the driver table. The
udp_tunnel_nic core is never told about it and still considers the ports
programmed, so the Rx tunnel offloads silently stop working after the
reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
inner headers are spread over all six Rx queues of the test port by
RSS, after a CORER they all land in a single queue, the same as without
the port. Removing the port later trips the WARN_ON() in
ice_destroy_tunnel() because its table entry is no longer valid:

  WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280 [ice]
  ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
  ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 type vxlan: -5

Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
programs the ports again. A PF reset keeps the package and the table, so
it is left alone, and so is a PF that fell back to Safe Mode because the
package reload failed.

Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
udp_tunnel_nic state of the netdev from being freed by a concurrent
unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
remove rtnl_lock dependency") need it for the port table as well.
The netdev is looked up only once RTNL is held, because it can be
unregistered and released while the rebuild waits for the lock.

i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
port offloads after reset").

Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
Signed-off-by: Petr Oros <poros@redhat.com>
---
v3:
- take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
  udp_tunnel_nic state against a concurrent unregistration of the
  netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
  rtnl_lock dependency") require it
- look the netdev up only once RTNL is held, it can be unregistered
  and released while the rebuild waits for the lock
- skip the replay when the PF is in Safe Mode
- commit message updated to match
- dropped the Tested-by and Reviewed-by tags because the code changed

v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com/
v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 9644b25e793557..536251abb84e05 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 	if (vsi && vsi->netdev)
 		netif_device_attach(vsi->netdev);
 
+	if (vsi && reset_type != ICE_RESET_PFR && !ice_is_safe_mode(pf)) {
+		struct net_device *netdev;
+
+		/* The netdev can be unregistered while this waits for RTNL,
+		 * so look it up only once the lock is held.
+		 */
+		rtnl_lock();
+		netdev = vsi->netdev;
+		if (netdev)
+			udp_tunnel_nic_reset_ntf(netdev);
+		rtnl_unlock();
+	}
+
 	ice_update_pf_netdev_link(pf);
 
 	/* tell the firmware we are up */
-- 
2.56.1

