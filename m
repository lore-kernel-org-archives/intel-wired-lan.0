Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753D8606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nf0qzmBH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jHah5yXQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 592F080C1C;
	Wed,  9 Dec 2026 14:33:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1WGc29Ke0d0g; Wed,  9 Dec 2026 14:33:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A59A880D7C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826801;
	b=UrO+z3kTgT4Jr/eboWgNrtDM0A96Z4qe9euaqtzSaw5VXZVE5n5AoKzmzs+pzE/O3xBh
	 sHXnruDaG+9ZI08ruJDHhDOotgilzX2wjSjWNmNu1741wIar618qRx/t5BtC++CsdD9Cb
	 MNlOns5qucMSYDJQ8kQzIf/3+BSJUwUhEMyo6qLhxBvTEyIawhT+CjyJU0oyRASPjPbcl
	 UheJN6wXoS4z+zUIl31/lUpmOlSpTnSe+xR6rtWdmonRxnM2mzXAhCo/vcDqBC1LPX3BG
	 d8L/Zqz7wXDzdPGwR8EEyxuMUrwPIX0dDPnhQXWrt9OFbpOe3TYDOsd7WSF6UYwxtRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ue1/saDuChT6bZt9JrHSplcRqmdG9oHk+477pGQNdK0=;
	b=P8xvk71GjkCpJzNFdFcyAUkV2b6hUB8Rr3/0fX0DLb3YX8D/iZyWpDuMRGkI5fFe/M2r
	 Fz35CDAR+TK5jQHXro47vVM+m2ES9f2HZM6I/jbwWub+9c+jdCZVhAufg07kyB3xi+Wvy
	 ysow6TnYxQ7iyQCGaiJFMl118Cw8N69ZpmdHuCbxx0YZ15OoUkK2PzCqZo5hAHE3pbMFq
	 md7ximoAfuBBwZjzwH97e5XYCkJvC3dhL3eMJDtppZ2x4Rrn6F84/L74eYCAfc1NFfHXm
	 eTmMdTOvQUZbFZIhIWrZoNDzngDFoWEA0bF1/jsQ6WxBZ+gC9uaQFlC8tE78dxtKXdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796826801;
	bh=Ue1/saDuChT6bZt9JrHSplcRqmdG9oHk+477pGQNdK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nf0qzmBHjNKSFDT3CfJut3MEHc2VS0wpj5h3TehUFjX/b5RCrdLjoiHV1JiKBy1dQ
	 eZ4YLBtOQ+o+TNg41nRq0cAqYDcUBMzPYNjwozTqNwMjL/+E+LI/VABzK3kJKE4MbU
	 jYkzhk93sIIuALEtSWvgmf/s69B3bpYB9KDVQlWyDDRBNQ8pwX1cPML2mP4buzf2AH
	 Ol+uErg35P5hGJXUn8Vk5SozwTzVgn+8YoTuPPOx4AVhSfWBeZy5Nxg+Hn26m1mV5N
	 pFoOj00MMgCePjfekISU0VfwoiGHR4uLd79FYq+Ehu3TDVtSA6zjOTO+uHSFyIC7ID
	 kqt5x7IOJ+Drg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A59A880D7C;
	Wed,  9 Dec 2026 14:33:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 60A94317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:33:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4557E60668
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rNszF5Q1E6By for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:33:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 08D4B605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=jHah5yXQ
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 08D4B605F3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796826799;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ue1/saDuChT6bZt9JrHSplcRqmdG9oHk+477pGQNdK0=;
 b=jHah5yXQGQuTswmu0emHyfa+7tQT8BQ2h7A/odcmE44B/sxkxTTtUVAORGx7oIaNDX2ANB
 3bTYtLYPNJxMg4y1D2zbtcJOWPu2z2tm9Gqp4rzz3GT/2hU932X6U1hJqoBltyDTg5qmxc
 wue33xYgK0lpiFwv9XRcMdkbhXzz2Ms=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-504-Xo0kFVPXP1Wv-kPB2ZBgXQ-1; Wed,
 9 Dec 2026 14:33:12 +0000
X-MC-Unique: Xo0kFVPXP1Wv-kPB2ZBgXQ-1
X-Mimecast-MFC-AGG-ID: Xo0kFVPXP1Wv-kPB2ZBgXQ_1796826782
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 451A1183B4D6; Wed,  9 Dec 2026 14:33:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C471B1956064; Wed,  9 Dec 2026 14:32:55 +0000 (UTC)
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
Subject: [PATCH net v3 08/10] ice: detect a PF reset that does not complete
Date: Wed,  9 Dec 2026 15:31:48 +0100
Message-ID: <20261209143152.1367868-9-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-1-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: jjfyIYaqdwjT8Rjpa2eSfC7AfDhIS0NkL-CahWc32iA_1796826782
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

ice_pf_reset() polls PFGEN_CTRL.PFSWR for up to
ICE_GLOBAL_CFG_LOCK_TIMEOUT + ICE_PF_RESET_WAIT_COUNT iterations, but
the timeout check after the loop still compares the counter with
ICE_PF_RESET_WAIT_COUNT alone. When the reset never completes the loop
ends with cnt == 5300, the check does not match and the function
returns success with PFSWR still set. A reset that completes just when
the counter reaches ICE_PF_RESET_WAIT_COUNT is reported as a failure
instead.

Check the PFSWR bit read last instead of the loop counter, the same
way i40e_pf_reset() does after its poll loop.

Fixes: c9a12d6d2091 ("ice: Increase timeout after PFR")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
---
v3:
- no change

v2: https://lore.kernel.org/all/20261207102028.1027184-9-poros@redhat.com/
v1: https://lore.kernel.org/all/20261002130752.2597259-9-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea210..5ee035407fda8d 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -1289,7 +1289,7 @@ static int ice_pf_reset(struct ice_hw *hw)
 		mdelay(1);
 	}
 
-	if (cnt == ICE_PF_RESET_WAIT_COUNT) {
+	if (reg & PFGEN_CTRL_PFSWR_M) {
 		ice_debug(hw, ICE_DBG_INIT, "PF reset polling failed to complete.\n");
 		return -EIO;
 	}
-- 
2.56.1

