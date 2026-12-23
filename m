Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E1E606A33B
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 07:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dhLeiQby;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbuCN1lB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2C0F80A58;
	Wed, 23 Dec 2026 07:56:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sg9BakGuCIEN; Wed, 23 Dec 2026 07:56:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 041B480E9B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012568;
	b=IiUN5tSYdtm1TE6gqbRsVJ2+atB1QOyqb8quOlWhwmqF0vtop7XHWQAvBZQdZo0sf5aj
	 2b077LBYZd6ViNwQZ77rzkgcbLAXh4/xKihUYyzkq04wbICwsj0kylZgMCuRw4muto/SH
	 YjEYXC1Tr3ZEqrHNfrrPwssgUt2bptO+8aWz4UcYe8lFS/kbbXjk/q22QaRNf6OAfZHIX
	 3yvHQEmFuvuKiSfCoMQYczDW25zWQj0U6exQa4j3YS/BT/9FFLFn/cl8jo2xVoSne7sx+
	 3O0fR3EZX6vciWprzkoGFWx+vmBet5kKtX/k4Zv5QN0/mLxPE9E3CDSesFt586A94Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
	b=OAlegPmk8Rf9AnFFxvANQ2cxWsyIS5qdYYqMgITKgOCBkZBaFdnQs62KLzx6PDXONnPf
	 6mCcjWqHNfaWw8mKRSy0NzhkSXiU+Gp4pl8XNhoiPFJ7k7+IdGMtXwFqLK4XdU5CkvSNB
	 hviguktiqJ/B8zT2mDRFdr2huLhdnQep5gL9RgZrxThVkkO6uje8hn61SrJYRE5vC6PED
	 2YKnzd41LrgQBZApbMBlmr1AzXOFf/2yknRNwc06VAopdZVqJHj0iPYKOMhMe58BqCDlt
	 Sm9KanQvIoboKMooBRp7K5n9Vlq7cKQaM61da2bVW9sW2HeElVqVAL2msHODVmVVuug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798012568;
	bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dhLeiQbyX4nMKjGnkzv0NWxxu7dPztL3yVsHuRLmxjcZvF6umdFtQN9kR87w3RTEW
	 3biCSaR/h8q1QRxfJJOZj5nOtVp1lMJ0ZCaoUJ2R+Y/rfS5uN4epYrKutm0dp1imw2
	 nCDL26H6LtMvOrOi9F2pSaJuPz+WVF/LAqq9MTHuqxLFk05o+xIREuQ6xcvyefrrHc
	 5bhKcuEhYcqEamFT+PXZ/B31DkOJdcNlH9ez4eBrp8fwN7ZsYGF9Kx5G8Q4+7CEmST
	 WiJXGA1FxhQNlGNCBU5vvvQ5LzLzXbJ0e1Tk5jiSnW79zK959q0mBquS+F2shpEzOe
	 a7EtP2dsvaKYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 041B480E9B;
	Wed, 23 Dec 2026 07:56:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DA722F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:56:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2D5B040AD0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:56:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tYWf8z_wkSOq for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 07:56:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7230940ACB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XbuCN1lB
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com
 [IPv6:2607:f8b0:4864:20::1332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7230940ACB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:56:05 +0000 (UTC)
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso498048eec.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 23:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798012565; x=1798617365; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
 b=XbuCN1lBsbnzTGU0QJE+42We/DDMaDjW2MD0xr96g6HF2nMhO4bjL9sGp6s3ldjSjK
 wDxACkmmoL17Jb5JUwR5b5vGSwcoVIu2Kj6V2LldZOfurAEEJPjNqP765aHTkuoyPtn0
 fnzNnoEk91Vb2ejwCIr4HoS4fWp3dJ247/3u1R16G0PnPuk3to/rONe6Zh9tfwa7p9N9
 cTxQWiFOA0szLrV++9NDNjbEZ6v166QkeKrINCsOe2V/2M6Haxn+SH4i6WKMVvPZXRNc
 8RjTdM5kL3qO9efDM4FnesU6+6v/pNrebrmczbyIQlo//vuqS/eSDx04mUzJQMfd2JkQ
 rpKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798012565; x=1798617365;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
 b=YKuzBgJjUlsHIF36yx+dDKmu630XJYiH3Mff0quyV7R2MO1V2h4M7IFgiqjdV0drCm
 hUvE8h/CQhGgkSvBlObvxqxmiGCv4hjYTMx4n9AOb1XaLPuC6NfY8haYt+UGUVYowjvM
 pTGqTWmm7ZvI+MFjtfWUsBD0yaga+iJF8AihD0HrFHvPaD9+nYHc34OrsCeVLg+KJ9+5
 RpIMoIzjXvONknb/TWnA6idxai1no6umZr0RG7E42I3JvdlTSfQiqknVnVFAKnBqKkVx
 OfMd6NB5Zbz1DqjNc7RvWOA3eHfkj6Er4qEs9AJMkojmA1FcfQXo7DnsDtZ3kTW0Mgw9
 LpcA==
X-Forwarded-Encrypted: i=1;
 AL+hErFHJanYK9d5ttlsoI9gx9/mqYvgCZ/Ms2ZuFbHLNCWVEQqv/NffjmEsKwbFGM7gFIt0TWjNbCe+bz44zEX91bA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFsH9eDoyFLAVvcOgDybh37TmWvvOmP8HKF24kAYf6T4U5Xbp3a
 kXCC5sBmK/7BqVTGvgbre1UrcylSip6IRZKqQiJm8bsYJGV/u+QkoInithj9TQ==
X-Gm-Gg: AZFdTZc7Kh0TSfLkMCfivudzH4XtGAaI107QOSsLXsL3Ro8N6UoIJl/BVrnE6oNNDMC
 6bVlukL2LSYQX+txnTdL2gunSDPzBcWNiZ0E5aU+i6UtyFRRobtTbjqgXR9oPtn40oQSl0Vg0Wd
 Wecfq2U0BOa16AADoYQLdBLyzGdRKu1+nqqdGGKe2Ueb625pxwdCD4Qx2dn0RTZ0gzJ96pl7Lb5
 iCbNvoBMbiN3eI3+M/dcDGRanADflTBVQHzB4aKLsQJEF3+y9ZDOA0EXoc/dKDILT58MuD7WqdG
 VBKyhuHNcq5WUzCvl820jk6mrltJZNCH8epp735dGrWEFEycNyGi/BnGRLhGN2xb7D3QF8y3Z5w
 eE4JVLVvVlOMrmzGrQXB68fPjmj1gtDsYmxqBCMhIT+LY6M8/BSCXKYrn95jT1qXPFJCW8wscWg
 NQwoR4DyjrhVGYKVk+lOpfIkW9wWcID3vTQtLkxZEBB9+wmtSwB1ZOno+Le4Mq0Lvu+MYIxJTvK
 SM9PHzISigFjOrnqDsIZLnSUsOGHYRgvEZEWUIbsWDe6CRPk0znFBvp+1/qmio6Q8wcIJH4jFC1
 bcOYkFtB8hG15UdgVUDdQQKXKQ2BGY3Gjar0HRjR/bXsElVMTK9dfokB4MOc5w==
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id
 5a478bee46e88-38b278d04fbmr6334244eec.22.1798012564968; 
 Tue, 22 Dec 2026 23:56:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm40203412c88.5.2026.12.22.23.56.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:56:04 -0800 (PST)
Subject: [PATCH iwl-net] ice: dpll: keep a valid lock status if the initial
 CGU read fails
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:55:48 +0000
Message-ID: <179801254853.3139202.17831772822205131968@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

ice_dpll_init_dpll() reads the initial lock status of the DPLL from
firmware with ice_dpll_update_state() before registering the dpll
device, so that the creation notification carries a valid value. The
return value is ignored. If the admin queue read fails,
ice_get_cgu_state() returns without writing the status, d->dpll_state
stays 0, which is not a value of enum dpll_lock_status, and the dpll
core reports it in the notification and in lock_status_get() until the
periodic worker succeeds in updating it.

Set the status to DPLL_LOCK_STATUS_UNLOCKED before the read, so that a
failed read leaves a valid value that the worker later replaces. The
failure is already logged by ice_dpll_update_state() and registration
is not made to fail, since the error can be transient (for example
during reset recovery).

Fixes: 7a1aba89ac54 ("ice: dpll: fix initial lock status of dpll")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ice_dpll_init_dpll() ice_dpll.c:4577-4578: ice_dpll_update_state(pf, d, true) result ignored; on AQ failure ice_get_cgu_state() (ice_ptp_hw.c:6117) returns before writing *dpll_state, so d->dpll_state stays 0 (enum dpll_lock_status starts at 1, include/uapi/linux/dpll.h:42). dpll_device_register() then notifies and ice_dpll_lock_status_get() (860-873) returns 0 until the periodic worker refreshes it. Needs a failing CGU admin queue command at probe (rare).
    
    Similar fixes:
    7a1aba89ac54: the same problem (state 0 reported at registration), fixed for the success path only.
    
    Not done: no reproducer; not run on hardware or with the affected device.
    
    Threat model: regular bug (a wrong status value reported for a short time after a rare firmware error).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/intel/ice/ice_dpll.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ice/ice_dpll.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 5148e419f49a..58f38f5f9ff4 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -4573,8 +4573,11 @@ ice_dpll_init_dpll(struct ice_pf *pf, struct ice_dpll *d, bool cgu,
 
 		if (type == DPLL_TYPE_PPS && ice_dpll_is_pps_phase_monitor(pf))
 			ops =  &ice_dpll_pom_ops;
-		if (cgu)
+		if (cgu) {
+			/* keep a valid status if the first read from FW fails */
+			d->dpll_state = DPLL_LOCK_STATUS_UNLOCKED;
 			ice_dpll_update_state(pf, d, true);
+		}
 		ret = dpll_device_register(d->dpll, type, ops, d);
 		if (ret) {
 			dpll_device_put(d->dpll, &d->tracker);
-- 
2.43.0

