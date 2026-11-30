Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B94606A68D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=G9q2vUuJ;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C0ucDm11
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 092CC60697;
	Mon, 30 Nov 2026 13:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X5QfLVOWWVub; Mon, 30 Nov 2026 13:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D7A660730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796044901;
	b=qG4S1N5Qm2meAmAmYV6E8HuXPMDGj/w2kXCm86xeVKlWKj/rwR2RbLDRpfanbw3uhBt2
	 nIVD8Ok76lhsxNPo4uBMQnO2WWwK20Ua/VlA3QYGfPOYNfMVLLp/yJygEK1YSNICiYdJO
	 vtgIHxpz0LBQdn9L5FdZDHotbPKu/2rONmfHhs0PKaDYdyaMeSQ38MhFOoQyxkNEhRzvF
	 3Lb7lj2nJ91FGlylQ3IjqT3tpU7eDjRltB52ZZ3cklyxXvy+3ztcPzx2d+moLEsigP52o
	 UN/lBfN+T1gQUhXzhFZajAqavE2CNw56UKQVO7ZBxz3fVx6QaDMvkK6pIUB9HUX6NtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796044901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GuY0LziU8NmT7d4XDbZ8T3dvpNocKcnEva4xGnSZB5Y=;
	b=Agj2rxgDV1Ev/0XfNxGReo4iR6qlljiAESxJLIafSU+wrO+bu+1W4FwrIfruWiztVTgW
	 sygKwe4osJJC4NHHGypqNXuW+qmcSTSr5se6Im9d5X/9k2BjyRNC/RwWgKbmRVYHEqV4+
	 zQvIkoaGRRF5gK2/MA2fkM/uF+yGANRZVjibravIumfIsfLVMjn56JVnOTqlGSNDuoQxb
	 KPFHOZSv/+nFiMYNh51ffV8CIfYVwIMMdfrYKFg/5VelrY2xNH+q+aFo4yJGcSQohxI6O
	 Tp/hjTZPofT2rPduAkUT8idsm6rzlJkP5xWnCuRZJ+Q6iAHs97p20s5Rucgg1xZH7Nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796044901;
	bh=GuY0LziU8NmT7d4XDbZ8T3dvpNocKcnEva4xGnSZB5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G9q2vUuJs8d5GRR09rM5hL/ju9kmKfdxbHXyWIv9BzoyPpNn16tT2CWDT62+a2mYa
	 FJC1dKzUbf1kMmzx8UJkDMcEXtl8l/3F4Ls9GR7DjWgKrI1fcm0ACGe9ZUSA/pySYf
	 2982DCWYlZuPfo2wMcGpzUa6KadVj6oeAc+RT8+Pgp5iV7fAqTHnmCH4j8V/BuwQGF
	 nAGUxp1KMxC0oqTwYxVzYfM4ZlQC1nAdI/iMQe4R+hWdCXPXM88mwAX6oXt8Yntt05
	 FqrC8wLjYM1FFJ6gyaYfkSvw03p98m9qTiq9xar+URLKSIHSTElIqhlAa2xptV5T6x
	 ybNSPim0wy5OA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D7A660730;
	Mon, 30 Nov 2026 13:21:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CCD1D712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:21:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CA82C401E0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:21:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nltYJezyAqZU for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:21:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CD2B540180
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=C0ucDm11
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CD2B540180
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796044897;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GuY0LziU8NmT7d4XDbZ8T3dvpNocKcnEva4xGnSZB5Y=;
 b=C0ucDm11v5BUHicgkRIWjEEZDIYuGTqFH0Gukw9XeildvOihfwoFfHgb845hORsm1OdJ3F
 HHMRhT82eMFa82FToAZ0M4lDEKfJK+ZoAFk3aqOtvIH8UdKG1+a00VffYr7vVnwNvE6yik
 1PJZQOnk51yx0eM/Idi4TW2QKDwXPm8=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-563-y5pjgVPeNOOPjy-gvRy4ag-1; Mon,
 30 Nov 2026 13:21:33 +0000
X-MC-Unique: y5pjgVPeNOOPjy-gvRy4ag-1
X-Mimecast-MFC-AGG-ID: y5pjgVPeNOOPjy-gvRy4ag_1796044890
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8A5E8195DE76; Mon, 30 Nov 2026 13:21:30 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7EB711801A67; Mon, 30 Nov 2026 13:21:23 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Ivan Vecera <ivecera@redhat.com>, Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Patryk Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v6 2/4] ice: do not leave switchdev mode while subfunction
 ports exist
Date: Mon, 30 Nov 2026 14:21:04 +0100
Message-ID: <20261130132107.1177185-3-poros@redhat.com>
In-Reply-To: <20261130132107.1177185-1-poros@redhat.com>
References: <20261130132107.1177185-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: tRWvthCgFxHkb-Z9Mo7J8uR8VlJf_KnQ8z2eHP_9ceQ_1796044890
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_eswitch_mode_set() refuses a mode change only while VFs exist, but a
subfunction port has a representor and a switchdev session too. devlink
core usually refuses the change first, because of the devlink rate nodes
the representors export, but ice exports none while DCB is active. A
switch to legacy then destroys the representor xarray under the running
session and the uplink stays in its switchdev configuration. Deleting
the SF port afterwards frees its devlink port while it stays
registered, so a later devlink port dump reads freed memory.

Refuse the switch to legacy while subfunction ports exist. Check
pf->dyn_ports, which only changes under the devlink instance lock held
here, while ice_sf_dev_probe() can change the representor xarray
without it.

Found by AI code review. Reproduced on an E810-C (FW 8.1.1, ICE COMMS
package 1.3.55.0) with the firmware LLDP agent off, without kernel
changes:

  dcb ets set dev $PF tc-tsa all:ets tc-bw 0:50 1:50 prio-tc 1:1
  devlink dev eswitch set pci/$BDF mode switchdev
  devlink port add pci/$BDF flavour pcisf pfnum 0 sfnum 88
  devlink dev eswitch set pci/$BDF mode legacy

The last command succeeded, the representor netdev stayed registered
and promisc off no longer took effect on the PF. Deleting the SF
port then returned 0 and the next devlink port list read its freed
devlink port, KASAN reported a slab use after free in
devlink_nl_port_fill(). With this patch the mode switch fails with
"Remove all subfunction ports before changing eswitch mode", after
the SF port is deleted it succeeds, and promisc off takes effect
again. No kernel selftests cover this.

Fixes: 977514fb0fa8 ("ice: create port representor for SF")
Signed-off-by: Petr Oros <poros@redhat.com>
---
v6:
- Check pf->dyn_ports instead of the representor xarray, which
  ice_sf_dev_probe() can change without the devlink lock of the PF.
- Refuse only the switch to legacy, so an unknown mode gets "Unknown
  eswitch mode" again.
- The message says what deleting the SF port does after such a switch
  and names the use after free that the devlink port dump then hits.
- New title, was "ice: do not leave switchdev mode while representors
  exist".
- Dropped Ivan's Reviewed-by because the check changed.
All after the Sashiko review of v5.

v5: https://lore.kernel.org/all/20261127085714.1207361-3-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_eswitch.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
index 6e7bba4738989b..44ef1fcfc6e4a5 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
@@ -356,6 +356,13 @@ ice_eswitch_mode_set(struct devlink *devlink, u16 mode,
 
 	switch (mode) {
 	case DEVLINK_ESWITCH_MODE_LEGACY:
+		/* subfunction ports have representors too */
+		if (!xa_empty(&pf->dyn_ports)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Remove all subfunction ports before changing eswitch mode");
+			return -EOPNOTSUPP;
+		}
+
 		dev_info(ice_pf_to_dev(pf), "PF %d changed eswitch mode to legacy",
 			 pf->hw.pf_id);
 		xa_destroy(&pf->eswitch.reprs);
-- 
2.56.1

