Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D5B606A684
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 07:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Mf+j88Px;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iTI+DRmD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 134CD408D1;
	Wed,  2 Dec 2026 07:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZT7zjMuPmt_8; Wed,  2 Dec 2026 07:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3570408C3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195826;
	b=FjhawrCom5QVNrxfSDnoQG4TH+CMYdeRXqi42mBHXe/o+HTJri3s4yCn3bUNJ8OeTO9m
	 P4u3OJ9BcAS2Ar/YMF+9BE3xsD/WO2Auzj2VfRhAgN8pvTFp6OrrBQJRuczR9Q2QhtXgb
	 MgH15rXoCMarN+X80a6+x3JfvonKJVcVe3Je3dtu3fx9br14cewpGDqEYdzU6C7iDDlW1
	 DTafGsrObeN1GrXT0Kmmb7QnVXd033m8t+Oymd+5/q3daYyOsqQPiONXgsW/Yp19OHLEO
	 qrslQFJMK7QDZMHKUUBn3dNYIHH7yq4HVLegyuRWZNhfWO58GkxVhngWe68a558QjYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 X-Scanned-By:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EOs7+6GosI8uWxfQxlo/VrwzoNDVG6SJqfok5Fx14fk=;
	b=OvOclBRAOZ2Ghn4UfqHo1TvQ9Sg0ccPfWgpvSdvbe9UOZj1p9vgtwYd4suivCxLPH4xk
	 cRujtVHyUqX3yu6JXMKK4OM0CZEAMLpeIm9+rJHVFQXUdWbWnPQHkY1a3z5mMosFxMA4r
	 g0Aj1uffsQKBZSmT+OTnH9m7DDsp4tyoe+x84CNzs0D39R7yZ8I17D/opqK6W5/drH3IU
	 A7OuBLU4uDs5FIPLfZX5IMdLHzaUhKfFFCjamNlLY/M27za1OizMSH0q36LusCLSZmCwZ
	 Vkw+7IHuxxYqgTwaZ0i0vqYnDJxhuqWeK1QLYHkTkkq1DG1qIaB7dnItu0wBBjckwDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796195825;
	bh=EOs7+6GosI8uWxfQxlo/VrwzoNDVG6SJqfok5Fx14fk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Mf+j88Pxjkp06WwyLi7Y2GDQqup0qJnFEzpq0+wBgiBY3O+CZ11gCfSWrPtBg32Lg
	 S/No/dBC00ajsQbDRpPLiJXHhHvVy8Xe2L09y31F0mylyHgZ4MytdfuCb/Z9NGp8uR
	 eLrpS8x6/Sg6GXObQ4gVfC4vsZZDk9pC4/Qurk3GxP0TbBUNc5JwuGUL6LwRbOCcph
	 OvDV/nEsvgsChKtskXYt3jRIf0hCQmnPBV8WzWRPmtvjWKwXqpodn0oiKg6wrEJtNA
	 1A0i/pTkVNGYKpx31qVdP3OF/Di0Lk1ZahAiGxYBjboi3gGJXJ5KxMcmw/Xp4YHlrz
	 QFxrNIgP1IMRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E3570408C3;
	Wed,  2 Dec 2026 07:17:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56069427
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3C6E560768
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qWJiGKUTmr6i for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 07:17:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 895986069C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=iTI+DRmD
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 895986069C
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796195823;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=EOs7+6GosI8uWxfQxlo/VrwzoNDVG6SJqfok5Fx14fk=;
 b=iTI+DRmD82xgBgHoDRhJcqecFu0eA4HyWUa6mUx6y22kJq5Cduql++4FBNnoMqpz+2O5+Y
 GntK7C0Lp2rZX6h7BCxSy5Kfq5pHU4+97t9lWNmqN31a1NGdKsx0hDA4UH6Gwkq+/cSga4
 01dA9/DxYQVc0IJ8NNG3W+8u8BuYdgs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-679-g2-hKwytMTyUYbXAMblwyg-1; Wed,
 2 Dec 2026 07:16:54 +0000
X-MC-Unique: g2-hKwytMTyUYbXAMblwyg-1
X-Mimecast-MFC-AGG-ID: g2-hKwytMTyUYbXAMblwyg_1796195812
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 782C11933B60; Wed,  2 Dec 2026 07:16:51 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 62E811806D1B; Wed,  2 Dec 2026 07:16:45 +0000 (UTC)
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
Subject: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc and
 switchdev
Date: Wed,  2 Dec 2026 08:16:36 +0100
Message-ID: <20261202071642.2527605-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: tIbAgT1pNZk6kN_W5M0arIc6nOTDVuRsgiNJ5ajc_FE_1796195812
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for the promiscuous and allmulticast handling of the ice PF VSI,
and two fixes for the teardown paths they rely on.

Patch 1 stops the service task in ice_remove() before the PF is torn
down, where it was stopped before commit 8a37f9e2ff40 ("ice: move
ice_deinit_dev() to the end of deinit paths"). Patch 3 queues a filter
sync when a switchdev session ends, and a session that still runs when
the driver is removed ends in ice_remove().

Patch 2 refuses to leave switchdev mode while subfunction ports exist.
Leaving it then orphans the session, and patch 3 resyncs the uplink only
when a session ends.

Patch 3 lets the eswitch own the promiscuous configuration of the uplink
while a switchdev session runs and resyncs the uplink filters from the
netdev flags when the session ends, so the uplink no longer ends a
session without its catch-all Rx rule or with a stale promisc state.

Patch 4 subscribes PF VSIs to multicast with one VLAN agnostic promisc
rule pair instead of a pair per VID, so a wide VLAN trunk on several
bridge ports no longer exhausts the switch lookup table. A port with a
vid 2-4094 trunk goes from 12292 to 4104 FLU entries.

v1 to v4 were posted to iwl-net, and v4 went into the iwl pull request
of 2026-11-13, where the Sashiko review found real problems in both
patches [1][2]. v5 reworked both and replaced v4. Since then the series
is posted directly to net, with intel-wired-lan in Cc, as discussed in
the thread on that pull request [3].

The series also differs from what I described in my replies to that
review. Patch 4 no longer keeps per-VID rules for any PF VSI, so the
per-VID re-add, the rollback and the vid 0 recipe swap handling I
described there are gone, and ice_clear_promisc() clears only the VLAN
agnostic pair. Instead of skipping the allmulti branch for a promiscuous
VSI, the subscription is reconciled from both flags in one place, and
with patch 4 the resync of patch 3 no longer drops the multicast rules
or clears IFF_ALLMULTI. In patch 3 a new VSI state bit keeps every
filter sync away from the uplink promisc configuration while a session
runs, and patch 1 makes sure that the sync queued at the end of a
session cannot use a freed netdev when the PF goes away.

"ice: restore DDP state during PFR recovery", which Tony sent to net in
the pull request of 2026-11-25 [4], also stops the service task in
ice_remove(), but before ice_free_vfs(). Patch 1 keeps the place after
ice_free_vfs() that commit f844d5212cb0 ("ice: Fix removing driver while
bare-metal VFs pass traffic") chose, so that VF drivers in the host
still get answers from the PF while they are removed. The two apply
together without a conflict, and ice_remove() then stops the service
task both before and after ice_free_vfs(), so one of the two calls
should go.

Patch 4 builds on the ice_vsi_sync_fltr() changes of patch 3, which
needs the switchdev code from v6.10, so 6.6 and 6.1 need manual
backports of patches 3 and 4. The loss of the uplink VLAN filters across
a switchdev session that patch 3 mentions is older than this series, and
with patch 3 it also shows after a promiscuous session. I will send a
fix for it separately.

Changes since v6, after the Sashiko review of v6:
- Patch 1 makes the stop after ice_free_vfs() final, it also disables
  the work and shuts the timer down, so the work can no longer be
  queued after the stop and the timer can no longer be armed. The
  recovery mode branch of ice_remove() gets the same final stop.
- Patch 3 uses READ_ONCE() and WRITE_ONCE() for the is_running accesses
  and releases ICE_CFG_BUSY in ice_vsi_sync_fltr() with
  clear_bit_unlock(), like the new sections.
- The remaining point of that review asks for a mutex instead of the
  ICE_CFG_BUSY bit, that is a cleanup for net-next, the bit is what
  ice_vsi_sync_fltr() and the VLAN ndos already use.
- Patches 2 and 4 did not change. Patch 1 changed code and does not
  carry its Reviewed-by tags, patch 3 has carried none since v6.

Changes since v5, all after the Sashiko reviews of v5 [5][6]:
- Patch 2 checks pf->dyn_ports instead of the representor xarray, which
  ice_sf_dev_probe() can change without the devlink lock of the PF, and
  refuses only the switch to legacy. New title, was "ice: do not leave
  switchdev mode while representors exist".
- Patch 3 drops a pending filter sync when a session starts, so that a
  session a reset creates again does not run the sync queued at the end
  of the old one, and adds a full barrier in ice_set_rx_mode() before
  the is_running test.
- The commit messages are corrected where the reviews of v5 showed them
  to be wrong or incomplete, and the message of patch 1 says which older
  problems on the other teardown paths are not changed here.
- Patches 1 and 4 only changed their messages, so they carry the
  Reviewed-by tags they got. Patches 2 and 3 changed code, so I did not
  carry Ivan's tags there.

The older problems that these reviews found next to the changed paths
are not addressed here, see my replies in the v5 thread.

Changes since v4:
- Posted to net directly instead of iwl-net.
- New patches 1 and 2, found while reworking the switchdev fix.
- Patch order swapped, the switchdev fix goes before the multicast one.
- Patch 3, previously "ice: preserve uplink DFLT Rx rule on switchdev
  release", reworked as described above.
- Patch 4, previously "ice: skip per-VLAN promisc rules when default VSI
  Rx rule is set", reworked as described above. It now also keeps the
  multicast subscription of a promiscuous VSI when allmulti is cleared,
  unless another VSI holds the DFLT rule.
- Dropped the Reviewed-by and Tested-by tags of v4, both patches changed
  too much to keep them.
- All commit messages say how the problems were found and how the fixes
  were tested.

Link to v6:
https://lore.kernel.org/all/20261130132107.1177185-1-poros@redhat.com/

Link to v5:
https://lore.kernel.org/all/20261127085714.1207361-1-poros@redhat.com/

Link to v4:
https://lore.kernel.org/all/20260708125755.706263-1-poros@redhat.com/

Link to v3:
https://lore.kernel.org/all/20260701133601.2118382-1-poros@redhat.com/

Link to v2:
https://lore.kernel.org/all/20260622113428.2565255-1-poros@redhat.com/

Link to v1:
https://lore.kernel.org/all/cover.1781786935.git.poros@redhat.com/

[1] https://lore.kernel.org/all/179495967132.3136.6714105968141020753@kernel.org/
[2] https://lore.kernel.org/all/179495967304.3136.16113490698897758196@kernel.org/
[3] https://lore.kernel.org/all/20261125124652.3843638-1-poros@redhat.com/
[4] https://lore.kernel.org/all/20261125224428.4126195-1-anthony.l.nguyen@intel.com/
[5] https://lore.kernel.org/all/sashiko-outbox-238568@kernel.org/
[6] https://lore.kernel.org/all/179585820824.3135.14448452752875011743@kernel.org/

Petr Oros (4):
  ice: stop the service task before the PF is unloaded
  ice: do not leave switchdev mode while subfunction ports exist
  ice: resync uplink filters after a switchdev session
  ice: use a VLAN agnostic multicast promisc rule pair for PF VSIs

 drivers/net/ethernet/intel/ice/ice.h         |   3 +-
 drivers/net/ethernet/intel/ice/ice_eswitch.c |  48 +++-
 drivers/net/ethernet/intel/ice/ice_main.c    | 262 ++++++++-----------
 3 files changed, 158 insertions(+), 155 deletions(-)


base-commit: aa40afa831ebfe45e40a23721711059f2ac584d4
-- 
2.56.1

