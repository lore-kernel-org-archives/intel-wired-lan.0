Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0747606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ymBQOnF9;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=hyhvaxhjv5dtxbt4icgr3aj2qq.protonmail2 header.b=Tbjo81TY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0AC560F88;
	Thu, 17 Dec 2026 18:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7EqiBGXvbZmt; Thu, 17 Dec 2026 18:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D84F860F8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531998;
	b=aDUwmjolCqSLKv9yw+7OzTcvawIZKW1OkUC7bKLZ8VMuWpsqla37iLi/Rzw/GMN1eCnR
	 YknkxIPehZ6SF0aPsZWeJIBryBKOd5dE3ZT5hdHY7b4ovoDuH8g7lVjQHjKGC9P+XREhb
	 zSc5h3QKk8UzUqmuO7cQGbZcTqYK1n/SHQ/abhGiZIGce4sfidv6HfH7b363lY1waFKC8
	 7BdZg/+gpIRLMoNYzcH6UHERYq6xQClwZI+rfyhxyLi83Sxd2KPXH5vBs8/CMEY6QGnSt
	 uR3DxLMoGKSiBbjbT7BCA5eiw/ul9qGf8QHTl/p8LvUBlaLXAz0teKt8ClXMn41uQdA==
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
	bh=bS78GYKzWvolRVxLVWQIFk3TjXDRrJd1+B4BFnYKE58=;
	b=NTjc/nu4a1kpJHWwlBXacPvHdEZwwxY5BAq1dSUnEqYwXAx3yTPzQ84JTYdYk93AQ8EA
	 Gk0AplBADf9w9W05liheuUjYLQ3fLbbFrCO+PeYptguNdpGJH2vjJumKQ6SW8lpDXOgWJ
	 bj0HZROieF6gvp7W2NCnA67U7fDF4SoFVKSxc+Yq3xn4zOJMxHjBC+SIASgTEz4hyZPNH
	 LSOWmWkK5X2eBzHaGJaPS5Xz7geIEZw0TL1rbzRStEKscvowTbQgj5hoHdbcDASza6d2g
	 8X991WKHpm+vUtz28EBnsLu0etDGEt+qvt5xhyA8Ti+YaGhMd4Ayd3qV1OoVFVo3eww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797531998;
	bh=bS78GYKzWvolRVxLVWQIFk3TjXDRrJd1+B4BFnYKE58=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ymBQOnF9Y55XxR9ip0KYOvROqKInb9oeCUqJ+aJtUFnPvbKFkQrHRq/xSxaZgHUo0
	 7dbNo1cdhezfFTggn9AiW1ix9QzfgLGf0zQSvWEvixi1H5OGX8fCHx2WfitKjQUIqW
	 Ssqg62H+r8QSUTPdRvpUTLAvADto29A8ML+SYSWKbg1KYokiQHGtmTD536s4DzmdjF
	 p39QMYiGGBUtmDn02LLsqrpdP1mBDD9TlcelvqzuQIk/6xGf3GFhfvIyiArMO1Si+r
	 /vOgBPQHHzY/9FpJQ7TVlef8ejQPBYAyL8rFNhTSFwPAgoQM6Y4fP3DQ/iV1iGjNSB
	 hXKXPiQiSuDkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D84F860F8C;
	Thu, 17 Dec 2026 18:26:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BC33FE5C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:43:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE367410C7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id POnrOEBVoUgB for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 14:43:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B062A41071
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.70.43.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.70.43.21;
 helo=mail-4321.protonmail.ch; envelope-from=uugzozefng@proton.me;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=hyhvaxhjv5dtxbt4icgr3aj2qq.protonmail2 header.b=Tbjo81TY
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B062A41071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=hyhvaxhjv5dtxbt4icgr3aj2qq.protonmail2; t=1797518493;
 x=1797777693; bh=bS78GYKzWvolRVxLVWQIFk3TjXDRrJd1+B4BFnYKE58=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Tbjo81TYZ9IFwErlWOrmorbLFqjIx/jP4BGFUeuDeKzDNPpdNXrcmZW2Zo+x6sMhY
 nF5aFUCMvKhZhrQHbEQQ/2PXrDnU8fF/FZINZ9D5QSpZsJqJsxOy+btFL9wSqEHZfU
 WMSgVPv/f0T1HVvNdtkCy1NKC0+g5cmAJqgV8WywOjiWP/MUAQitz68PZQEOUoxNni
 H0Oj8PBW/T39/vC5mOTwm8H4jorRJ1rdicK3DEXmez93VMr71Y/b6u45MMKpKqCUZ7
 Acu7TdoN9lN5yvN5YkzFdvw/T22tjVa0cO0bubmbd/NJwX/Pc58svmm5JD0O6HA/cZ
 kkcWc5mGUOJtA==
Date: Thu, 17 Dec 2026 14:41:26 +0000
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
Subject: [RFC PATCH iwl-net 2/2] igb: do not move a MAC filter to another pool
Message-ID: <179751846181.2053091.15861979562084096395@proton.me>
In-Reply-To: <179751846180.2053091.14346563811317698271@proton.me>
References: <179751846180.2053091.14346563811317698271@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 730addd478062272411bde5b641462a88d87c31d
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A VF can take the receive address entry of another pool by asking for
a MAC filter with the same address. With the MAC address of the PF,
which is always in entry 0, the PF stops receiving frames for its own
address, and the VF gets them. A VF can move the entry of a PF macvlan
address or of another VF's filter the same way. When the PF adds the
address of a VF filter to its unicast list, the entry can move from the
VF to the PF.

igb_add_mac_filter_flags() takes the first entry that is free or that
holds the same address, and writes the new queue into it. It has
reused an entry with the same address since commit 872f923c5b38 ("igb:
Allow filters to be added for the local MAC address"). This lets a
steering filter change the queue of an existing entry. The same
function also adds the filters of the PF and the VFs, and for those the
queue is the pool.

Reuse an entry of another queue only when the entry or the new filter
is a steering filter. Each pool then gets its own entry for an address
that another pool uses, as before that commit. When no entry is free,
the request fails with -ENOSPC, as for any new address. Steering
filters exist only on i210, which has no VFs. Without VFs, all other
filters use the queue of the PF, so the new condition never applies
there.

The PF still lets a trusted VF, or one whose MAC the host hasn't set,
request a filter for any valid unicast address, as such a VF may choose
its own MAC. I don't know which pools a real 82576 or I350 delivers
such a frame to. The emulated 82576 delivers it to every pool that has
an entry for the address.

An AI code review found this. AI tools wrote this patch, the test
scripts and this message, and ran the tests. The tests confirmed the
bug on an unmodified kernel, without error injection, on the 82576 that
QEMU 8.2.2 emulates (-device igb). A VF asked for a filter with the
address of the PF, once from the kernel that drives the PF and once
from a KVM guest that got the VF through vfio-pci. Receive address
register 0 then pointed to the pool of the VF, and the PF got none of
three frames sent to its address. With this patch the same test found
register 0 unchanged, and the PF got all three. For a PF macvlan
address, a filter of the other VF and a VF filter whose address the PF
added, the test checked that the first owner kept its entry and its
frames. It also covered the PF removing such an address again, a reset
of the requesting VF and a request made while all registers were in
use. No kernel selftest was run, because none covers igb SR-IOV. Not
tested on real hardware, and not on i210, which QEMU doesn't emulate.

Fixes: 872f923c5b38 ("igb: Allow filters to be added for the local MAC addr=
ess")
---
AI agents wrote this patch, its message and the test scripts, and ran
the tests. Models of other families reviewed the patch and the message.
No person has reviewed or tested it. An AI agent can't certify the DCO,
so there is no Signed-off-by. Please review the patch, and take it over
under your own name if it looks right.

Not new and not changed here: if no receive address entry is free, the
failed request still keeps its slot in the VF filter list until the VF
is reset. The patch also leaves alone an i210 case that QEMU can't
test: a unicast address can still overwrite a steering entry for the
same address.

Models used: patch, test scripts and test runs by Claude Fable 5.2.
Models used: message, test runs and rebase by Claude Opus 5.5.
Models used: review by GPT 6.3 Astra, Gemini 4 Neon and Gemini 4 Carbon.
Written with AI assistance.

 drivers/net/ethernet/intel/igb/igb_main.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethern=
et/intel/igb/igb_main.c
index a122a6d3e1ab..174da9af25c4 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -7900,10 +7900,12 @@ static void igb_set_default_mac_filter(struct igb_a=
dapter *adapter)
 /* If the filter to be added and an already existing filter express
  * the same address and address type, it should be possible to only
  * override the other configurations, for example the queue to steer
- * traffic.
+ * traffic. Without steering the queue is a pool, and one pool must not
+ * take over the entry of another.
  */
 static bool igb_mac_entry_can_be_used(const struct igb_mac_addr *entry,
-=09=09=09=09      const u8 *addr, const u8 flags)
+=09=09=09=09      const u8 *addr, const u8 queue,
+=09=09=09=09      const u8 flags)
 {
 =09if (!(entry->state & IGB_MAC_STATE_IN_USE))
 =09=09return true;
@@ -7915,6 +7917,10 @@ static bool igb_mac_entry_can_be_used(const struct i=
gb_mac_addr *entry,
 =09if (!ether_addr_equal(addr, entry->addr))
 =09=09return false;
=20
+=09if (entry->queue !=3D queue &&
+=09    !((entry->state | flags) & IGB_MAC_STATE_QUEUE_STEERING))
+=09=09return false;
+
 =09return true;
 }
=20
@@ -7941,7 +7947,7 @@ static int igb_add_mac_filter_flags(struct igb_adapte=
r *adapter,
 =09 */
 =09for (i =3D 0; i < rar_entries; i++) {
 =09=09if (!igb_mac_entry_can_be_used(&adapter->mac_table[i],
-=09=09=09=09=09       addr, flags))
+=09=09=09=09=09       addr, queue, flags))
 =09=09=09continue;
=20
 =09=09ether_addr_copy(adapter->mac_table[i].addr, addr);
--=20
2.43.0


