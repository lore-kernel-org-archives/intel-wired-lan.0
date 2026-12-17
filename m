Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3A7606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JuMp8SzE;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=b23bv664dvh2tbitn2ref76dly.protonmail2 header.b=Q99+rOtg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0CA360FA0;
	Thu, 17 Dec 2026 18:26:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9BM7M-AxTHwN; Thu, 17 Dec 2026 18:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07DAC60F9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531998;
	b=GSR3e/l7LbqNlBsioTDwrzUHbXwCv0JUm7aypbKyobgn0v2N/qJ5cbVfoIZTA/EGzBUt
	 k3xqCBRnzq2e16jhWEv1y3V7pIVTF0N+ZUN+pfNY5ctQ/d/wJ3MBda9o71V/DfhUnbkMI
	 guUflVrS0LeT7h2Bq9WEesJR2mZ/WFk3YQiLTghyXw1sG2kzQ2lefyG9vaLt6jz2NJRLJ
	 eWTzdu+AWL8ULcenAYhziGR6tOx8IcZtT1133hzCLCFAp1F25xMtjS+Y+m/Xm/CMwd//d
	 ZGwZNWDlI7I+SVKKIFXxvovLm/VDywn7Y0vaU0GpMLlfI9YztIyg/l5v7O0Iry3In6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HEOMJ8nVHj0AoIvED7eIGiD0pQsrXCOc736p5Z7gBlQ=;
	b=au1hI9L9RhxhGpf8HsFap9aZdfCXANl6nZpL8v4/SmUSYs/Xkcx4TSXMIVmtO4U2qEpb
	 mC4Y5NJvfKL3WxOQxc+j2KFKnLMpNkMTIOWk3kwUdS2H6pQPUIjbaFuqwtBfcEVsNnZ6Q
	 gB8FQfUQ3OeldZCv986AvMHTxVzBzwWBq+OOwIsbTr4ZV1Q/B91vUV68wT/HPSYb/9Dv8
	 XjmB4r/NXdX5GNNF6VEKuIqx87xuvNzANjqN0dOGXkk9zv3qGCwj5CC/y/P2MTaxva4zL
	 rBYyprNxa+oWT61mZAd6qXGtgxizSXhJjX+e19ZSutf8QG0mIy8k9n6RxjFuWeuqcfw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=b23bv664dvh2tbitn2ref76dly.protonmail2 header.b=Q99+rOtg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797531998;
	bh=HEOMJ8nVHj0AoIvED7eIGiD0pQsrXCOc736p5Z7gBlQ=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JuMp8SzEZek2TfAFD68H8wJI4Zu6yZCefJy3SB7kzhiI6fDFgYazEIud/7BDgHCPI
	 b1dhlzx3aBdD42xYhMum5VVAAxbfQr/YqB4J/aZ7gF9NpRFbg/3wSphUdJmaiD5QjG
	 YiM2oT899qyRfffhsAE8DBxNrCy8AGHsusW9i4XfswmPKNo4Vn4KxqS00Mp6BynuXC
	 QgwftfecQi4o6nKweF0Vc7qrB3I7Tu5BLb6PhukniLeE3YbEdiu7odUZ0BjL4os9D4
	 zu9Zt4LMFbqMHPtGEGhobrFzpqLN4mIEY056/bdZ7HpsYi2uN/Btsb25UkgH81l/N3
	 ZUucGpzRB03pA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07DAC60F9D;
	Thu, 17 Dec 2026 18:26:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 831F61BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:41:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 754D860F2D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:41:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FQKnnPKqKqId for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 14:41:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90EC260F2C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.9.210.45
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.9.210.45;
 helo=mail-06.mail-europe.com; envelope-from=uugzozefng@proton.me;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=b23bv664dvh2tbitn2ref76dly.protonmail2 header.b=Q99+rOtg
Received: from mail-06.mail-europe.com (mail-06.mail-europe.com [85.9.210.45])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90EC260F2C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=b23bv664dvh2tbitn2ref76dly.protonmail2; t=1797518484;
 x=1797777684; bh=HEOMJ8nVHj0AoIvED7eIGiD0pQsrXCOc736p5Z7gBlQ=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Q99+rOtgTASSCdFtfKDAjsPHHF2Xu8Hb4LQkdWMrMCRPYvJK4aSYWYum6PiBYaR8H
 TKS2uo2R/HpBXz1LMRKd/2sAyDtcgbmW2ULBC3WwFsYr5aaAgxsiVtCNSkf8o1U78k
 73jM7OWJdqaJFKrDgijIWlzhm8YGFDdx9GzfxikHISGqXx7pbNZSCvDPm2k162UYKq
 3AoPsdhvlESjdMj8aeOtmVsIHXIBh3nGP55kB0nOU6ydudAz3WH+cdLawHqKYeMox+
 xwQcJYegmwNVVPDlSYzuzBBLtJHwxbruL4vBLEvOr45aAMaom1JeaLAU0mWEo+jybw
 w8r2EAF6tM6mA==
Date: Thu, 17 Dec 2026 14:41:20 +0000
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Yury Kylulin <yury.kylulin@intel.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [RFC PATCH iwl-net 1/2] igb: remove the MAC filters of a VF when the
 VF is reset
Message-ID: <179751846180.2053091.6310825663826132360@proton.me>
In-Reply-To: <179751846180.2053091.14346563811317698271@proton.me>
References: <179751846180.2053091.14346563811317698271@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 0ec23f39b6ffb764c312f97e751cdf66399909fa
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 18:26:27 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A VF can ask the PF for extra unicast MAC filters. When the VF is reset,
the PF resets the VLAN and multicast filters of the VF but keeps its
extra unicast filters. They stay in the receive address registers while
the VF is down, after its driver is unbound and after a function level
reset. They also keep their slots in the list that all VFs share. When
another driver binds the VF, possibly in another guest, it receives
frames for addresses it never asked for.

Remove the filters in igb_vf_reset(), as ixgbe_vf_reset_event() does.
igbvf adds its filters again each time it comes up, as it does for its
multicast addresses.

The PF rejects filter requests from an untrusted VF whose MAC the host
has set. Such a VF can still hold filters that it added while it was
trusted, or before the host set its MAC. It now loses them at its next
reset and can't add them again.

An AI code review found this. AI tools wrote this patch, the test
scripts and this message, and ran the tests. The tests confirmed the
bug on an unmodified kernel, without error injection, on the 82576 that
QEMU 8.2.2 emulates (-device igb). A filter that a VF had added stayed
in the receive address registers after the VF went down, after unbind
and after an FLR. With the VF passed through to a KVM guest, the next
guest given the same VF got the frames meant for the previous guest's
filters. With this patch the filters were gone in each case, and a VF
that went down and up had its filters again. No kernel selftest was
run, because none covers igb SR-IOV. Not tested on real hardware.

Fixes: 4827cc37796a ("igb/igbvf: Add VF MAC filter request capabilities")
---
AI agents wrote this patch, its message and the test scripts, and ran
the tests. Models of other families reviewed the patch and the message.
No person has reviewed or tested it. An AI agent can't certify the DCO,
so there is no Signed-off-by. Please review the patch, and take it over
under your own name if it looks right.

Models used: patch, test scripts and test runs by Claude Fable 5.2.
Models used: message, test runs and rebase by Claude Opus 5.5.
Models used: review by GPT 6.3 Astra, Gemini 4 Neon and Gemini 4 Carbon.
Written with AI assistance.

 drivers/net/ethernet/intel/igb/igb_main.c | 25 ++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethern=
et/intel/igb/igb_main.c
index 4ad11a038367..a122a6d3e1ab 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -155,6 +155,7 @@ static void igb_set_default_mac_filter(struct igb_adapt=
er *);
 static int igb_uc_sync(struct net_device *, const unsigned char *);
 static int igb_uc_unsync(struct net_device *, const unsigned char *);
 static void igb_restore_vf_multicasts(struct igb_adapter *adapter);
+static void igb_clear_vf_mac_filters(struct igb_adapter *adapter, int vf);
 static int igb_ndo_set_vf_mac(struct net_device *netdev, int vf, u8 *mac);
 static int igb_ndo_set_vf_vlan(struct net_device *netdev,
 =09=09=09       int vf, u16 vlan, u8 qos, __be16 vlan_proto);
@@ -7797,6 +7798,9 @@ static inline void igb_vf_reset(struct igb_adapter *a=
dapter, u32 vf)
 =09/* reset multicast table array for vf */
 =09adapter->vf_data[vf].num_vf_mc_hashes =3D 0;
=20
+=09/* remove the MAC filters the vf asked for */
+=09igb_clear_vf_mac_filters(adapter, vf);
+
 =09/* Flush and reset the mta with the new values */
 =09igb_set_rx_mode(adapter->netdev);
 }
@@ -8057,6 +8061,19 @@ static int igb_uc_unsync(struct net_device *netdev, =
const unsigned char *addr)
 =09return 0;
 }
=20
+static void igb_clear_vf_mac_filters(struct igb_adapter *adapter, int vf)
+{
+=09struct vf_mac_filter *entry;
+
+=09list_for_each_entry(entry, &adapter->vf_macs.l, l) {
+=09=09if (entry->vf =3D=3D vf) {
+=09=09=09entry->vf =3D -1;
+=09=09=09entry->free =3D true;
+=09=09=09igb_del_mac_filter(adapter, entry->vf_mac, vf);
+=09=09}
+=09}
+}
+
 static int igb_set_vf_mac_filter(struct igb_adapter *adapter, const int vf=
,
 =09=09=09=09 const u32 info, const u8 *addr)
 {
@@ -8083,13 +8100,7 @@ static int igb_set_vf_mac_filter(struct igb_adapter =
*adapter, const int vf,
 =09switch (info) {
 =09case E1000_VF_MAC_FILTER_CLR:
 =09=09/* remove all unicast MAC filters related to the current VF */
-=09=09list_for_each_entry(entry, &adapter->vf_macs.l, l) {
-=09=09=09if (entry->vf =3D=3D vf) {
-=09=09=09=09entry->vf =3D -1;
-=09=09=09=09entry->free =3D true;
-=09=09=09=09igb_del_mac_filter(adapter, entry->vf_mac, vf);
-=09=09=09}
-=09=09}
+=09=09igb_clear_vf_mac_filters(adapter, vf);
 =09=09break;
 =09case E1000_VF_MAC_FILTER_ADD:
 =09=09/* try to find empty slot in the list */
--=20
2.43.0


