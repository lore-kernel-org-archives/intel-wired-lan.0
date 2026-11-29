Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1268606A684
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3xbVJERE;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=PIgh1rR9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1D416077C;
	Mon, 30 Nov 2026 16:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HfyF2_kfJN-D; Mon, 30 Nov 2026 16:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 215CA6076B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055728;
	b=BVZac5Dtet79Hh3lTIJl4cwNtTtcJbc/1K09tPwzDmPBZ5FaDFIThMfIBxaZ1yXb7SZp
	 KhzxqkFBK31is+Bym1l7m9grhZyiSIk5WvAtyS7VQMpHQ+r5o7q9686lkPKkSfwIf68j8
	 e4h7EhSkLIKp3DaLz87BeCmBVcCjLPVNsI3vvA2KVi1NTs0xcfzHg/K5gR30ftAJNGGkZ
	 MW/C27h61CQiCQdKtYO0n9giCRuCS692SyMo63bC+apnB+Sv+Pq/T6Y3TggaAk5+uxjvO
	 vuMDR9+smp37U5cy+Q4suDlzFZjH5mDtR1yUTqRoYa2j7xNGjd01H+uN1wZcTTEElIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:Feedback-ID:
	 X-Pm-Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=99io8xY6rV1J5elAUzJ6j1vYnMzCyCPpdAyB0uvB/fM=;
	b=FyCK4JazgYtdFYXtp1EArNZSyxV2UhUsKjMAKeBTMEzioSC+8dfqEiayHRP3nH+Gj9lj
	 JSgqyku2Yu79+iAldmQn0Z1fL0/7aj6rDH6ZXCyrD69shf7B2q09ARq8uI8jJWg1zDhR9
	 s2Xchyt6RQqkxfc535mqVCDvSZkXxSRuVG71eKWfQQufrxRtrVmTKGsmgll/YKANC/VWb
	 nCiRXPBFi/zwFBsJrq/fhyAfklpegrYxgzhDhqPcuOxtfev5s9CNoAuCfYqrEJ404qHTS
	 h7N98GXdp3R2rsxB1KmH4wnHlnsY3KWlyCVRj9KPTuOGaHdO/EPtOAasTiSkcEMGK7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=PIgh1rR9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055728;
	bh=99io8xY6rV1J5elAUzJ6j1vYnMzCyCPpdAyB0uvB/fM=;
	h=Date:To:From:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=3xbVJEREODXk+V00r3rML9FnyF/5jFlPBfZE5s8Wk3hyWSMDpVP/vtjGa/e1yWj/d
	 U4iOqK7jDkad+icXE8jY+rT4sY8qVN2U2l7ykLIQHoOW1U0WfYCluq5ao3uskgPaiz
	 vpWuqG4FpJq5bHBRx+u+px9pprVVS1pEKsc++P2GysDIOjndEeLZZKrs7zHtYPRhCo
	 0S3m+IZsCVyD8ebBEQnK2Y8ASIdY6jQXdcgSsAqcY5b+FM0J11Yfx3EUHt+cL4II1X
	 tt7gwP2LuyVrircMBGo9KoHwoalz6FrQoEqHXd23LtyD0JztDWYKo7YM9Ge5gGGLM+
	 zog6YEdIIZfmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 215CA6076B;
	Mon, 30 Nov 2026 16:22:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE6D73C0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 06:00:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4B8160611
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 06:00:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nLoAeEwt2k5c for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 06:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29C8C6060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.70.43.27
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.70.43.27;
 helo=mail-4327.protonmail.ch; envelope-from=lee@jaeyeong.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=jaeyeong.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256
 header.s=protonmail2 header.b=PIgh1rR9
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29C8C6060C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 06:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
 s=protonmail2; t=1795931991; x=1796191191;
 bh=99io8xY6rV1J5elAUzJ6j1vYnMzCyCPpdAyB0uvB/fM=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=PIgh1rR9JLByh+wzTfoEbTtoeLJM+fSLwiqziQ4TtWUlCCAXn+daMo0SiykOvcaZE
 leh0VjmCMct+qFxwQvEkv3vlCfFOYUT57CrqG/HX70xO01mzNKsuvh9aVzSswENzJW
 HokfnGLl+X+hvvnyHdirycgSw8ga5VWa8BFa9yqv3sdu9e8mntM6z+yEfGL/GC6LTH
 ai3ODdtX1GNQbX2N7uHsj0wvbCgwPK/xogn2f4uMZ/d3D1lQP7LCW1Q3R44J40bGjg
 kWNsWF7wHJ5TFYBOErqxfvqDoxepcc0ejKu2ANtbtkWIB4xwjnkQw2VJ1Lz1jxPbym
 mju0SUETMch3A==
Date: Sun, 29 Nov 2026 05:59:44 +0000
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Jaeyeong Lee <lee@jaeyeong.cc>,
 stable@vger.kernel.org
Subject: [PATCH net] ice: fix XDP ring leaks on setup failures
Message-ID: <20261129055937.273668-1-lee@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: fe1d52c2572d6f1f6da8ffbf59988030f079f048
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the ring statistics allocation fails, the XDP ring has not yet
been published in vsi->xdp_rings. ice_free_tx_ring() only releases
the resources owned by the ring, not the ring allocation itself, so
the ring is leaked.

If ice_setup_tx_ring() fails, it leaves desc NULL. The unwind loop
consequently skips that ring and leaks its ring statistics. The caller
releases the ring allocation, but not the statistics allocation.

Free an unpublished ring directly when statistics allocation fails.
Unwind every published ring regardless of whether descriptor
allocation completed so that both fully and partially initialized
rings release their resources.

Fixes: 288ecf491b16 ("ice: Accumulate ring statistics over reset")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/net/ethernet/intel/ice/ice_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethern=
et/intel/ice/ice_main.c
index 47c6798c9..522492d58 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -2542,7 +2542,7 @@ static int ice_xdp_alloc_setup_rings(struct ice_vsi *=
vsi)
=20
 =09=09ring_stats =3D kzalloc_obj(*ring_stats);
 =09=09if (!ring_stats) {
-=09=09=09ice_free_tx_ring(xdp_ring);
+=09=09=09kfree(xdp_ring);
 =09=09=09goto free_xdp_rings;
 =09=09}
=20
@@ -2568,7 +2568,7 @@ static int ice_xdp_alloc_setup_rings(struct ice_vsi *=
vsi)
=20
 free_xdp_rings:
 =09for (; i >=3D 0; i--) {
-=09=09if (vsi->xdp_rings[i] && vsi->xdp_rings[i]->desc) {
+=09=09if (vsi->xdp_rings[i]) {
 =09=09=09kfree_rcu(vsi->xdp_rings[i]->ring_stats, rcu);
 =09=09=09vsi->xdp_rings[i]->ring_stats =3D NULL;
 =09=09=09ice_free_tx_ring(vsi->xdp_rings[i]);
--=20
2.43.0


