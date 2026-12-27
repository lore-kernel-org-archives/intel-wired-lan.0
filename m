Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B36606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 14:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LZ/W+U+S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDloh9DB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1558D6063E;
	Mon, 28 Dec 2026 14:16:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rC0IqZVMim0g; Mon, 28 Dec 2026 14:16:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6658D60627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798467389;
	b=r26jIGiWs9tTLE5wlqDYTOHPC5E8LNXzl+EZTxIW3EUALfSNx3p7gov32MN/EmSTCCBW
	 XDYG09LfCtNsqNYbXVjUOa1t7A1FHIM8raN5ciLlhUhg5dQxn0EB5o42Qgw6diN6MBE7s
	 LzviUb6zHMw4fHLPx8lCTSHgLba6SWvkLuot9Gua4f5waBV8cPPWzTHN5dRRO8xExHW6c
	 mEzlYCICQbeIKl3n0tMkzZ7lPj5xKh55yPLo4Zt0RZHXK4s8bwiXC9NW54j1TdXs1aHP0
	 Yi2HY1rrVzRcHIZrm483Db/AasoybbDm145yGe+0+iCO1y/ZCbMC8s7rII2Hp+RI+qQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=VjGIxtLfibwlltlpgGCiCrgzJvdcFSWXCrdcE0jSHxs=;
	b=p+1cMa1Elr2TSYBX8DriSPXuHZWo3SseS6GTSOun51eokOFUJv8zavugnf5FwKe44ej1
	 fH14kCckBRpQeKBokujQcPdfiP4AiSbZfUmh7DIYcY6xUzX9Ks8SNRGouslq3dvuEj1ZV
	 0/PpGvTdZV+Pv8CRkHAa/QX5lbBjr3wvYaVT3wYWnlYGCN6syWN284iErq24rMEEkz2RW
	 Pw7DQEeT2AeVQ285IIkSk8Q0TduPnJI9xsxKeupskTDWqgJW5hj2IF0i2LnDjciptKmqm
	 BKl8r8vMoNABImqPMe3ZphUYZu1ZCA2kIq8j3vbqAhGjY+qO0pt3tNYUuH+f7uy+0pA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDloh9DB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798467389;
	bh=VjGIxtLfibwlltlpgGCiCrgzJvdcFSWXCrdcE0jSHxs=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=LZ/W+U+SAkbi0gw5i8a/1yFcMEf8GclZHCCFecDeYbAZg5hLa74NInDYp9VUeUPhG
	 J1g+g921ps1Ch7EHhxWKdRT11FZhhhSYxdriZ3r6qIDagWVxuqUyhEc8g96N6pCiRq
	 +c3O5qBZNrpCXzncGtwaStht1Y0ipbir/sjGWa5ooPsLbPWbCkDXwNvOJc9taCE8pe
	 vDs720I4UV3t08cvGlzeoTyyH0lvY0ggbU8K2ijiYhb0gUfZwYA2A3EihjZmaKBisY
	 qL9WpAAjTt9rH1ZMfZWkbOpvdv18Gi79IMAdXntSLowcoGYm/t8fMYQLI1UT9zLRVM
	 OpD5HmmT0Ri8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6658D60627;
	Mon, 28 Dec 2026 14:16:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 39B4FBEC
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 15:14:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 36C62605D8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 15:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dMJShXI0az3P for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 15:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 69F63605AF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+proshkapro25.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MDloh9DB
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 69F63605AF
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 15:13:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 596F660CDD;
 Sun, 27 Dec 2026 15:13:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 850921F000D9;
 Sun, 27 Dec 2026 15:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798384435;
 bh=VjGIxtLfibwlltlpgGCiCrgzJvdcFSWXCrdcE0jSHxs=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=MDloh9DBvUJRL4H/B6OlpSa84WqMdrsQLfEWziWfdKO3w+Q4lqjKov56/06xLtoQo
 IINZ7GK9pTETYL9w1AAtwIeu9nLHeeyKJclm5HZE9ypJ714yV9V4P2lixt5TcetCNr
 kfkk859yI01MyOovHcklivXLKHVOCibwAFGx5MWqvVuR8xFt5Z771GPlB4ulGkad78
 I1unvpRS0YJySsrnovLrfvyxkcHjGtyj4SEPsDemZmAko4Qg8XlooCIqYH/UrFxGYH
 SBIuaP7gpeMGHnlY0wmDR82Dq221AX3wesIU6e0CzMEFSNVIw91b00x+QRouQ9XVyc
 0KvJbGlNs0bJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 097D6580D4;
 Sun, 27 Dec 2026 15:13:54 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 18:13:52 +0300
Subject: [PATCH iwl-next] ice: Hoist synchronize_rcu() out of XDP ring loop
 in ice_destroy_xdp_rings()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-perf-ice-hoist-synchronize-rcu-v1-1-33077c985af8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN0QrCMAwAf2Xk2YCrWIu/Ij5sWWYj0o2km9Oxf
 7fq43Fwt4KxChucqxWUZzEZUoF6VwHFJt0YpSsMbu987dwJR9YehRjjIJbRXomiDknejEoTtp0
 /UPDNkUKAEhmVe1l+gwvI84GJlwzXv7GpvTPlbx+27QOAtZ5BjAAAAA==
X-Change-ID: 20261227-perf-ice-hoist-synchronize-rcu-bd63c86a5c88
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384433; l=2359;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=Wu29Jl1YipknRyG+AY95NXRVamQ+Nk6LgmhwuS5/T8s=;
 b=elP8ea0dimDhr4olqbmbBB07LnpK0c2cPDU4w6+4SjlhieGWvvubdCNQOQ+y2sS6YRSB/xQdv
 uULihMCw/q9DqJ+itOnXpFwv0FaE8db7iL2qQXh7o/nzUEmFRBqzb3l
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 14:16:27 +0000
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
Reply-To: proshkapro25@gmail.com
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Egor Demkin <proshkapro25@gmail.com>

In ice_destroy_xdp_rings(), synchronize_rcu() is called inside the
`ice_for_each_xdp_txq(vsi, i)` loop for every XDP Tx ring whose
descriptors are allocated.

On systems with many CPUs/queues (e.g. 128+ queues on E810 servers),
this executes `vsi->num_xdp_txq` sequential RCU grace periods instead
of one, causing multi-second stalls during XDP detach or VSI teardown.

ICE_VSI_DOWN is already set prior to calling ice_destroy_xdp_rings(),
and both ice_xdp_xmit() and ice_xsk_wakeup() check ICE_VSI_DOWN before
accessing XDP rings. Waiting for a single RCU grace period before the
loop is therefore sufficient to ensure all in-progress RCU readers
across all XDP queues have completed before any ring is freed.

Fixes: f9124c68f05f ("ice: synchronize_rcu() when terminating rings")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static scan for synchronize_rcu() calls inside
  loops, followed by AI-assisted caller review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/net/ethernet/intel/ice/ice_main.o`
  (0 warnings) and checked with `scripts/checkpatch.pl --strict` (0 issues).
- Not runtime-tested on ice hardware.
---
 drivers/net/ethernet/intel/ice/ice_main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 4124a18e9..b30eff2ae 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -2812,12 +2812,12 @@ int ice_destroy_xdp_rings(struct ice_vsi *vsi, enum ice_xdp_cfg cfg_type)
 	}
 	mutex_unlock(&pf->avail_q_mutex);
 
+	synchronize_rcu();
+
 	ice_for_each_xdp_txq(vsi, i)
 		if (vsi->xdp_rings[i]) {
-			if (vsi->xdp_rings[i]->desc) {
-				synchronize_rcu();
+			if (vsi->xdp_rings[i]->desc)
 				ice_free_tx_ring(vsi->xdp_rings[i]);
-			}
 			kfree_rcu(vsi->xdp_rings[i]->ring_stats, rcu);
 			vsi->xdp_rings[i]->ring_stats = NULL;
 			kfree_rcu(vsi->xdp_rings[i], rcu);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-perf-ice-hoist-synchronize-rcu-bd63c86a5c88

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


