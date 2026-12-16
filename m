Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1344606CB38
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jtxCO6SZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kr8ztoyH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D189D8211A;
	Wed, 16 Dec 2026 10:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fFo26okKvsP8; Wed, 16 Dec 2026 10:23:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 716B2820CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416635;
	b=sV6YVpnLFxH92kA1ZPRPxcIeaitWfOEqRWRElo9S2iJjQtrukT5jVeD3KsFpfZX61r5U
	 BbBiZGNql6oIf2pYe3qs4BTRbf2LsjNlfLq+zfxfhAmtsXEjP1K+qGYBz6PVjP775goCH
	 dvkBpYlOWd2HLPp8OSeojWQKrZercniUvs1LtVnaLceuXYJEs1oZVuUrfLNx63cf9+NGz
	 4x/XfUV90Rv5cEo5hj5ZUcRNAVhAgHlUgpEAptsLU+w13in/ScIn4mhbNttknh5NinXrC
	 yz0eUegWBXdSGQS7sv05mrKecs2XXKyca12O+zTx8+ndFcdwqH0/ymxJs29jTVLFerQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
	b=CjH6oae/QsRJ2dIxYutl4DJxCl+fhOI+XiWCussPHR7lA7wjuQi/RxB3iD8/mePUVdMQ
	 AOrTi0kH2bmfrE/vkG5ranS6tB2OUA5Kc8egWVo0EyWl9jVfbt+E3urCoOhhDk1Dpmr46
	 qHcFeBc0ptDhRAE5WWEOk/cH8Ft2UpDb9QiP5A2bNBfhKKt+y6joN9gyhNdPZfFdkOAM/
	 Kp+ftr4S0zYpl91gB0rHXJWaok25tlyWKLpOSI5yJ1WmrlUzp9waOKxrok3nI6stIP/Uy
	 0ck03sJgI8ITQszDeGUQI56VcVWgKssthywN2+cDOH74MSfotZOcUcCXOkD3DA0i8eA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kr8ztoyH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416635;
	bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jtxCO6SZAYM+hRjUMPjvGdATBMOs5scUh2A9wkftODFcoTB32motw25XCTmFen+GK
	 o+cxfcxQD6fZoELm3Owtz/gV6RF/j/6sJdUnzLrlJOFjA+7yKEGS0xMGVmyFbHR9Xq
	 ZVJ8cHEK9qV/LEpuN7ZFKeC0Vew3h/qVAnozrdHMucmBZb+PAKYXcJ4/4VrJxBcA1I
	 BJGUoOw1MJWAjM67wnM8qHgU5eMfY6ZLV3rltz2/eODNheBwcOt0bWY8ipdVCCNXb4
	 jSaD8Cj27pxnq5DgTsmIUMgJLq20qsxVmt/NZtvIZmJn28dsnZo9m5OVCALcXfFmpZ
	 DTyNnblxPqgAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 716B2820CA;
	Wed, 16 Dec 2026 10:23:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F4DC111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1426D8210B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0OTmJTdB2Iq4 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F037820CF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3sgyiawukd2cxyfsnlttlqj.htrnsyjq-bnwji-qfsqnxyx.txztxq.twl@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=Kr8ztoyH
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8F037820CF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-94a37bdbae0so300384785a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416625; x=1798021425; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
 b=Kr8ztoyHktxMzyTW7uXMfbiuFq5/1CGgvnwkb70mIbrL4Bd2gjC3D85G6TasWkqyla
 0EC4r15030gWsQU8t7F+RXhxRY/m54MiMWi9x9hvM8nNiS5pyEcYkOXzaS0poOabdFtG
 n626JAQxLAiO/iA8SL0bCq7WEVx1QdmKUZTbR7IWxBY0Kbcbx/Uo5iducM+vB45C7uu2
 bUnW6v5Rv65X5ouFZo2ThM06mSNeqC+KKxFmD34FLE1q2JmnPc7coyJEm+h9qDD5Qi1T
 zbBnifge+x+HRQ06TTcgSXwGuP2e7umVH/EWDaNzBWdh0+jHxTDBNcwbAdeOQfvYJxkF
 +Ayg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416625; x=1798021425;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FLN2gQy9QwESYKgQAni5M6pjnNzV5OyvZHS/WfoeraM=;
 b=JHpWe1lPOr3uJEEU4DMoBKyyzD+hKclfbi0eEp2eBdgm/IG0TNAx87ClVJ5De/cYBH
 k1S0ym2eXYYcUAB2pmizk4D0PeZQQi5N34Dki7ia22++7kTR6N+7yeNapB+a2cNDkpps
 egExZFGJwFsp/MXMVFW5ipfubcoVrpfekte1i8QTmfqrpi7mpTYKeY4Hd7EyuMgAAQLo
 CIdtTGytCXYL2CA1mIeC8WadxaCZBFeVFLSyeUHaizYcGUtXtNbVYK15qi8EDxW1M6cj
 8wpmERUcJq7O6wsQJ1IfjDcWXBZO6fgKbnnj3XP1eq5P2OpKq82Pm7domXrotKqBBTCJ
 CPcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMXDZFj3h26I88d7ZZcGTHdrR9zBuaDUMxXAInCvh/jrXOIBxaMmZv+O/AK9ekmrpRGN09PIdiksr0q3skN2o=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGHIBs+vAh2oKHErizwzBJ29yjXvEGZJG6mWMrWuxz2IruMvowP
 EK9b5371gn55gM+UDcIlfnpQunziYIVTnW1St+kE8PTn6YciHcrsmr7JcZ4T5VvXil4mNdUunS/
 ewg==
X-Received: from qkoj16.prod.google.com ([2002:a05:620a:4110:b0:93e:56ae:e177])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4515:b0:949:b9db:f736
 with SMTP id af79cd13be357-94d487a0163mr426659885a.25.1797416624979; Wed, 16
 Dec 2026 02:23:44 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:25 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-9-stani@google.com>
Subject: [PATCH iwl-next v2 08/14] idpf: psp: add support for psp key rotation
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for PSP master key rotation:
- Introduce VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST (563),
  struct virtchnl2_psp_rotate_keygen_request/_response,
  VIRTCHNL2_EVENT_PSP_ROTATE_KEY (4) and
  struct virtchnl2_psp_rotation_event/_data.
- Implement the key_rotate PSP device op with
  idpf_psp_rotation_request(), which fails with -EOPNOTSUPP if
  VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was not granted.
- Make the PSP device generation follow the master key generation of
  the CP. The CP owns the two master keys and also rotates them on its
  own: a function may not even be allowed to request a rotation. It
  reports the generation of the master key with each RX key and in its
  reply to a rotation request. The PSP device generation advances when
  that generation does, instead of only when the PSP core rotates, so
  the generation of an association identifies the master key of its RX
  key whoever rotated. It advances by one whatever the number of
  rotations of the CP, as the PSP core only compares generations. The
  RX path, in a later patch, reports for each packet the generation of
  the master key that the key phase bit of its SPI selects: the
  associations of a master key that the CP discarded stop matching.
- The PSP core gives the generation to an association before the RX key
  is allocated. If the CP rotated on its own since the last RX key, that
  generation isn't the one of the new RX key: the allocation fails with
  -EAGAIN, once, as the generation is updated for the next one. An RX
  key of an older master key than the one already known is refused.
- A rotation request that failed or timed out doesn't change the
  generation, nor does one for which the CP doesn't report a newer
  master key generation, which fails with -EIO. If the CP still rotated
  after a timeout, the late reply is logged, and the rotation is handled
  as one that the CP did on its own.
- Handle VIRTCHNL2_EVENT_PSP_ROTATE_KEY in idpf_recv_event_msg() with
  idpf_psp_rotation_event(), which logs the new master key generation.
  The PSP core isn't told about the rotations it didn't request, like
  in mlx5: the associations aren't marked stale and no notification is
  sent. Document the limitation.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 129 ++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |   6 +
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |   9 ++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 104 ++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   3 +
 include/linux/net/intel/virtchnl2.h           |  53 +++++++
 7 files changed, 305 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 50ef5c037a38..94d508ba51f6 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -100,6 +100,12 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 		return;
 	}
 
+	/* The next PSP device starts at generation 0, the master keys of the
+	 * CP are learned again
+	 */
+	psp->generation = 0;
+	psp->cp_gen_valid = false;
+
 	/* The counters cover the time since the core init */
 	atomic_set(&psp->keys_allocated, 0);
 
@@ -125,6 +131,51 @@ static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
 	return 0;
 }
 
+/**
+ * idpf_psp_gen_sync - Make the PSP device generation follow the CP
+ * @adapter: private data struct
+ * @psd: PSP device, locked
+ * @cp_gen: master key generation reported by the CP
+ *
+ * The CP owns the two master keys which derive the RX keys. It rotates them
+ * when the PSP device asks, see idpf_psp_key_rotate(), and on its own: a
+ * function may not even be allowed to ask. It reports the generation of the
+ * master key with each RX key, and the new one in its reply to a rotation
+ * request.
+ *
+ * The PSP device generation advances when the master key generation of the CP
+ * does, so that the generation which the PSP core gives to an association
+ * identifies the master key of its RX key, whoever rotated the master keys.
+ * It advances by one whatever the number of rotations of the CP: the PSP core
+ * only compares generations, and a multiple of the 7 bit range of the PSP
+ * device generation must not look like no rotation.
+ *
+ * Return: true if the PSP device generation advanced.
+ */
+static bool idpf_psp_gen_sync(struct idpf_adapter *adapter,
+			      struct psp_dev *psd, u32 cp_gen)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+
+	lockdep_assert_held(&psd->lock);
+
+	if (!psp->cp_gen_valid) {
+		psp->cp_gen = cp_gen;
+		psp->cp_gen_valid = true;
+		return false;
+	}
+
+	/* Not newer, e.g. an RX key of the master key already known */
+	if ((s32)(cp_gen - psp->cp_gen) <= 0)
+		return false;
+
+	psp->cp_gen = cp_gen;
+	psp->generation = (psp->generation + 1) & PSP_GEN_VALID_MASK;
+	psd->generation = psp->generation;
+
+	return true;
+}
+
 /**
  * idpf_psp_rx_spi_alloc - Allocate a PSP RX SPI and key
  * @psd: PSP device
@@ -135,6 +186,13 @@ static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
  * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
  * request.
  *
+ * The PSP core gave the generation of the PSP device to the association
+ * before calling this op. If the CP rotated the master keys on its own since
+ * the last RX key, that generation isn't the one of the master key of the new
+ * RX key, whose packets would be dropped: fail with -EAGAIN. The generation of
+ * the PSP device was updated, so the next allocation succeeds.
+ * An RX key of a master key older than the one already known is refused.
+ *
  * Return: 0 on success, negative error code on failure.
  */
 static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
@@ -143,6 +201,7 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
 {
 	struct idpf_adapter *adapter = idpf_netdev_to_adapter(psd->main_netdev);
 	struct idpf_psp_rx_key rx_key;
+	u8 gen = psd->generation;
 	int err;
 
 	/* Only version 0 keys are allocated, see idpf_psp_register() */
@@ -157,6 +216,19 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
 		return err;
 	}
 
+	idpf_psp_gen_sync(adapter, psd, rx_key.generation);
+	if (rx_key.generation != adapter->psp.cp_gen) {
+		memzero_explicit(&rx_key, sizeof(rx_key));
+		NL_SET_ERR_MSG_MOD(extack, "PSP RX key of a stale master key");
+		return -EIO;
+	}
+
+	if (psd->generation != gen) {
+		memzero_explicit(&rx_key, sizeof(rx_key));
+		NL_SET_ERR_MSG_MOD(extack, "PSP master keys rotated by CP, try again");
+		return -EAGAIN;
+	}
+
 	key->spi = rx_key.spi;
 	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
 	memzero_explicit(&rx_key, sizeof(rx_key));
@@ -164,10 +236,67 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
 	return 0;
 }
 
+/**
+ * idpf_psp_key_rotate - Rotate the PSP master keys
+ * @psd: PSP device
+ * @extack: netlink extended ack for error reporting
+ *
+ * The PSP core suggests the next generation before calling this op. The
+ * generation follows the master key generation of the CP instead, see
+ * idpf_psp_gen_sync(). The rotation fails if the CP doesn't report a newer
+ * master key generation than the one already known.
+ *
+ * If the request fails, the generation doesn't change. If it timed out, the CP
+ * may still have rotated: the outcome is logged, see
+ * idpf_psp_recv_late_reply(), and a rotation is handled as one that the CP did
+ * on its own, see idpf_psp_rx_spi_alloc().
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static int idpf_psp_key_rotate(struct psp_dev *psd,
+			       struct netlink_ext_ack *extack)
+{
+	struct idpf_adapter *adapter = idpf_netdev_to_adapter(psd->main_netdev);
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	bool known = psp->cp_gen_valid;
+	u8 gen = psp->generation;
+	u32 cp_gen;
+	int err;
+
+	psd->generation = gen;
+
+	err = idpf_psp_rotation_request(adapter, &cp_gen);
+	if (err) {
+		if (err == -EOPNOTSUPP)
+			NL_SET_ERR_MSG_MOD(extack, "PSP key rotation request not granted by CP");
+		else
+			NL_SET_ERR_MSG_MOD(extack, "PSP key rotation request failed");
+
+		return err;
+	}
+
+	if (idpf_psp_gen_sync(adapter, psd, cp_gen))
+		return 0;
+
+	if (known) {
+		NL_SET_ERR_MSG_MOD(extack, "PSP master key generation not advanced by CP");
+		return -EIO;
+	}
+
+	/* The first master key generation that the CP reported, no RX key
+	 * was allocated before: the rotation still starts a new generation
+	 */
+	psp->generation = (gen + 1) & PSP_GEN_VALID_MASK;
+	psd->generation = psp->generation;
+
+	return 0;
+}
+
 /* PSP device operations, see idpf_psp_register() */
 static struct psp_dev_ops idpf_psp_ops = {
 	.set_config	= idpf_psp_set_config,
 	.rx_spi_alloc	= idpf_psp_rx_spi_alloc,
+	.key_rotate	= idpf_psp_key_rotate,
 };
 
 /**
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
index 4b51a7acf875..f4f7dd735498 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -12,6 +12,8 @@ void idpf_psp_register(struct idpf_adapter *adapter);
 void idpf_psp_unregister(struct idpf_adapter *adapter);
 void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			      const struct libie_ctlq_msg *ctlq_msg);
+void idpf_psp_rotation_event(struct idpf_adapter *adapter,
+			     const struct libie_ctlq_msg *ctlq_msg);
 
 #else /* !CONFIG_INET_PSP */
 
@@ -23,6 +25,10 @@ static inline void
 idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			 const struct libie_ctlq_msg *ctlq_msg) { }
 
+static inline void
+idpf_psp_rotation_event(struct idpf_adapter *adapter,
+			const struct libie_ctlq_msg *ctlq_msg) { }
+
 #endif /* CONFIG_INET_PSP */
 
 #endif /* !_IDPF_PSP_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 5de8119959d3..f6618b564faa 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -36,6 +36,12 @@ struct idpf_psp_rx_key {
  *	      requests are sent without vport_ctrl_lock, while a soft reset
  *	      rewrites the vport and a hard reset frees it. Set in
  *	      idpf_vport_alloc().
+ * @generation: PSP device generation. A copy, as the PSP core overwrites the
+ *		one of the PSP device before a key rotation.
+ * @cp_gen: master key generation of the CP that @generation stands for, see
+ *	    idpf_psp_gen_sync()
+ * @cp_gen_valid: @cp_gen is set. The three are protected by the PSP device
+ *		  lock.
  * @keys_allocated: RX keys allocated
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
@@ -46,6 +52,9 @@ struct idpf_adapter_psp {
 	u8 saidx_width;
 	u32 psp_caps;
 	u32 vport_id;
+	u8 generation;
+	u32 cp_gen;
+	bool cp_gen_valid;
 	atomic_t keys_allocated;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index 84f2bb7491d8..7be110ded7c9 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -195,6 +195,98 @@ int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
 	return err;
 }
 
+/**
+ * idpf_psp_rotation_request - Request a PSP master key rotation
+ * @adapter: Driver specific private structure
+ * @cp_gen: filled with the master key generation of the CP after the rotation
+ *
+ * Return: 0 on success, -EOPNOTSUPP if VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was
+ * not granted, other negative error code on failure.
+ */
+int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST,
+		.timeout_ms	= IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
+	};
+	const struct virtchnl2_psp_rotate_keygen_response *resp;
+	struct virtchnl2_psp_rotate_keygen_request req = { };
+	int err;
+
+	if (!(adapter->psp.psp_caps & VIRTCHNL2_CAP_PSP_REQUEST_ROTATION))
+		return -EOPNOTSUPP;
+
+	req.vport_id = cpu_to_le32(READ_ONCE(adapter->psp.vport_id));
+	/* req.domain stays zeroed: VIRTCHNL2_PSP_DOMAIN_NONE */
+
+	err = idpf_send_mb_msg_stack(adapter, &xn_params, &req);
+	if (err) {
+		net_warn_ratelimited("%s: err %d\n", __func__, err);
+		return err;
+	}
+
+	resp = xn_params.recv_mem.iov_base;
+	if (xn_params.recv_mem.iov_len >= sizeof(*resp)) {
+		*cp_gen = le32_to_cpu(resp->master_key_generation_id);
+	} else {
+		net_warn_ratelimited("%s: invalid reply of %zu bytes\n",
+				     __func__, xn_params.recv_mem.iov_len);
+		err = -EIO;
+	}
+	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
+
+	return err;
+}
+
+/**
+ * idpf_psp_rotation_event - Handle a VIRTCHNL2_EVENT_PSP_ROTATE_KEY event
+ * @adapter: Driver specific private structure
+ * @ctlq_msg: event message, its receive buffer is released by the caller
+ *
+ * The CP rotated the master keys, it reports the generation of the new active
+ * master key, which is logged. The CP also sends the event for the rotations
+ * that the driver requested.
+ *
+ * The PSP device generation follows a rotation that the PSP core didn't
+ * request when the next RX key is allocated, see idpf_psp_rx_spi_alloc(): the
+ * associations whose master key the rotation discarded stop matching the
+ * packets of their key phase once the first RX key of the new master key is
+ * handed out. The PSP device lock, which protects the generation, can't be
+ * taken here: it is held across synchronous mailbox requests that are
+ * completed by the mailbox task running this handler.
+ *
+ * The PSP core itself is not told: these associations aren't marked stale and
+ * no key rotation notification is sent. mlx5 has the same limitation, see "no
+ * support for protecting against external rotations" in
+ * mlx5e_psp_key_rotate(). A PSP core helper for drivers, doing what
+ * psp_nl_key_rotate_doit() does after the ->key_rotate() op succeeded, would
+ * lift it.
+ */
+void idpf_psp_rotation_event(struct idpf_adapter *adapter,
+			     const struct libie_ctlq_msg *ctlq_msg)
+{
+	const struct virtchnl2_psp_rotation_event *rt_event;
+	const struct kvec *buff = &ctlq_msg->recv_mem;
+	u32 gen;
+
+	if (!idpf_is_psp_ena(adapter)) {
+		net_warn_ratelimited("PSP not enabled, ignoring PSP rotation event.\n");
+		return;
+	}
+
+	if (!buff->iov_base || buff->iov_len < sizeof(*rt_event)) {
+		net_warn_ratelimited("Invalid payload size for PSP rotation event, payload size: %zu, expected min: %zu\n",
+				     buff->iov_len, sizeof(*rt_event));
+		return;
+	}
+
+	rt_event = buff->iov_base;
+	gen = le32_to_cpu(rt_event->psp_rotate_event.active_master_key_generation_id);
+
+	net_info_ratelimited("PSP Rotation Event processed, active master key generation %u.\n",
+			     gen);
+}
+
 /**
  * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
  * @adapter: Driver specific private structure
@@ -202,17 +294,29 @@ int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
  *
  * libie passes the replies to requests that timed out to idpf_recv_event_msg().
  * The RX key of an allocation reply is wiped.
+ * A key rotation reply is logged: the request failed, see
+ * idpf_psp_key_rotate(), so a rotation applied late is handled as one that
+ * the CP did on its own.
  */
 void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
 			      const struct libie_ctlq_msg *ctlq_msg)
 {
 	const struct kvec *buff = &ctlq_msg->recv_mem;
+	const struct virtchnl2_psp_rotate_keygen_response *rot_resp;
 
 	switch (ctlq_msg->chnl_opcode) {
 	case VIRTCHNL2_OP_PSP_ALLOCATE_KEYS:
 		if (buff->iov_base)
 			memzero_explicit(buff->iov_base, buff->iov_len);
 		break;
+	case VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST:
+		rot_resp = buff->iov_base;
+		if (ctlq_msg->chnl_retval)
+			net_warn_ratelimited("PSP key rotation failed after timeout\n");
+		else if (rot_resp && buff->iov_len >= sizeof(*rot_resp))
+			net_warn_ratelimited("PSP key rotation applied after timeout, master key generation %u\n",
+					     le32_to_cpu(rot_resp->master_key_generation_id));
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
index 36c8d48ca8e5..c8a92baf85d0 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -13,5 +13,6 @@ int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
 			   struct virtchnl2_psp_get_caps *caps);
 int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
 			       struct idpf_psp_rx_key *key);
+int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen);
 
 #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 155ef14357dd..a36e8f4c0fca 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -114,6 +114,9 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
 	case VIRTCHNL2_EVENT_LINK_CHANGE:
 		idpf_handle_event_link(adapter, v2e);
 		break;
+	case VIRTCHNL2_EVENT_PSP_ROTATE_KEY:
+		idpf_psp_rotation_event(adapter, ctlq_msg);
+		break;
 	default:
 		dev_err(&adapter->pdev->dev,
 			"Unknown event %d from PF\n", event);
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index ace4cfe2b28f..9edaa9dfb3fa 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -86,6 +86,7 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_DEL_FLOW_RULE			= 553,
 	/* Crypto/PSP opcodes */
 	VIRTCHNL2_OP_PSP_ALLOCATE_KEYS			= 560,
+	VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST		= 563,
 	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
 	VIRTCHNL2_OP_PSP_GET_CAPS			= 565,
 };
@@ -301,6 +302,7 @@ enum virtchnl2_event_codes {
 	VIRTCHNL2_EVENT_UNKNOWN			= 0,
 	VIRTCHNL2_EVENT_LINK_CHANGE		= 1,
 	/* Event type 2, 3 are reserved */
+	VIRTCHNL2_EVENT_PSP_ROTATE_KEY		= 4,
 };
 
 /* Transmit and Receive queue types are valid in legacy as well as split queue
@@ -1985,4 +1987,55 @@ struct virtchnl2_psp_allocate_keys_response {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_allocate_keys_response);
 
+/**
+ * struct virtchnl2_psp_rotate_keygen_request - Request master key rotation
+ * @vport_id: Virtual port ID
+ * @pad: Reserved/padding
+ * @domain: Key domain, must be zero-filled if VIRTCHNL2_CAP_PSP_DOMAIN was
+ *	    not granted
+ */
+struct virtchnl2_psp_rotate_keygen_request {
+	__le32 vport_id;
+	u8 pad[4];
+	struct virtchnl2_psp_key_domain domain;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_psp_rotate_keygen_request);
+
+/**
+ * struct virtchnl2_psp_rotate_keygen_response - Master key rotation response
+ * @vport_id: Virtual port ID
+ * @master_key_generation_id: Master key generation id
+ */
+struct virtchnl2_psp_rotate_keygen_response {
+	__le32 vport_id;
+	__le32 master_key_generation_id;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_psp_rotate_keygen_response);
+
+/**
+ * struct virtchnl2_psp_rotation_data - Master key rotation async event payload
+ * @active_master_key_generation_id: Active master key generation id
+ * @pad: Reserved/padding
+ * @domain: Key domain
+ */
+struct virtchnl2_psp_rotation_data {
+	__le32 active_master_key_generation_id;
+	u8 pad[4];
+	struct virtchnl2_psp_key_domain domain;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(24, virtchnl2_psp_rotation_data);
+
+/**
+ * struct virtchnl2_psp_rotation_event - Master key rotation async event
+ * @event: Event opcode (VIRTCHNL2_EVENT_PSP_ROTATE_KEY = 4)
+ * @pad: Reserved/padding, aligns @psp_rotate_event to 8 bytes
+ * @psp_rotate_event: Rotation event payload
+ */
+struct virtchnl2_psp_rotation_event {
+	__le32 event;
+	u8 pad[4];
+	struct virtchnl2_psp_rotation_data psp_rotate_event;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(32, virtchnl2_psp_rotation_event);
+
 #endif /* _VIRTCHNL_2_H_ */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

