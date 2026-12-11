Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61B6606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=N4JZLYlC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPjwevMM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CCD9406E0;
	Fri, 11 Dec 2026 12:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AHvY75iuFRGI; Fri, 11 Dec 2026 12:34:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCAA1405E7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992472;
	b=OYuT7Oqd0tiVVe6A5ScaAKImm8o5go8IDfNZI/94nwhEY7x5Vf4Q/cRqCoieu2VCtnv1
	 iDDfJFRuUkRBFKKZOOkk12AHUsGHe8CPguUoOXzoyR6NzWppZOIFmp6xNuCMYew5mSWxh
	 wbEWZq0HsI49LGIBcO9l1atzbmTW3wf+jXHotcl07FpPKmMFxCr6+CcEJbXsmP/g3hJZN
	 GAoRKtJkY3pgycO1N7ailKOSw306mfdhGUhNzl6GSEIfOdqys5T6e/4bxPCMEeBoKU8PZ
	 +LPaptUqLEqK35+y/d/Rbucye0RS3EIRKIpH6MQfatdSWH+Uy8mtyaSMG4N8LuNHEaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=lT3IuoL0nbez0V7M5JnUkvTqKY0RHRIpAwhoywvv/FQ=;
	b=cbXW3UGwY9IqWDh+dIy8OH9Tqqbc3qLTnNlW0gLbHAd9twAhmyppSUzwGnZoZx2lbUVG
	 Mf3K18cg0t+aHQbd/z3cyBLqAclkpqGN2MeNOHXqt3f6mRggG8HiZxXUmOsHqy1G9+069
	 5dL5STlsivRuejCcimg+y7HEHUFfXF/T9t4CyCzcxh2jRqtIF5fVJkoAjqXG6QUldrice
	 iTIugEP5mrGUnKbnipcC3aUUw8AUa9VHA+Ok3VBhUmj18cps7TMzCfvpLJarXJZ+8Ybqk
	 6CyPheY+2v76bi71HPIbdTumIYeMj0Ic6+zinlg4sFC9aPqmNxg9VDnM/cXnJgIBc0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796992472;
	bh=lT3IuoL0nbez0V7M5JnUkvTqKY0RHRIpAwhoywvv/FQ=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=N4JZLYlCLNZh7FdtuMmyfmiSZOA7sZIy8Y4TUz9XtX3EYUuwkI1X9DoWiuTCBVdA4
	 kDNdsFRhVJesPAzHPZXUXE6j4t/PoIZOdf8XbqLkSRpTCQWHGoXE9pVoQkdH5baBr4
	 RTA7NkdvvMa+LC4PTUoxgha/dD3Fhqrs9KK9gi+KTN+ieICIu8xy+7r+wSc2zZ/1L+
	 ri2xCw/ni5oFrSWORBRr7qULz445MlKWXX6CMpinZXEiCpbiz9XzPP57DuhGkmUZ6k
	 uFqyaVc99exK6XwosLOX65hJhlUnS/20uZ47iPCrxRDQnogn4LDwP9bkrYvu1mQU8i
	 yveB59QrDsvLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCAA1405E7;
	Fri, 11 Dec 2026 12:34:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B80DA762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:34:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA38F605E9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XAS1EK3p1rTV for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:34:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5003605E6
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZPjwevMM
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A5003605E6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:34:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A903455DB;
 Fri, 11 Dec 2026 12:34:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088131F0092B;
 Fri, 11 Dec 2026 12:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796992469;
 bh=lT3IuoL0nbez0V7M5JnUkvTqKY0RHRIpAwhoywvv/FQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZPjwevMMYwPw9CJUTeH5/x4GVc89/jx+mfFlHXdWj8IovrjOLdzcJjQwWp2NfbZqe
 DcmUE4FiK5QSyjSF8gQoSlJlhQavmrPpYIAo26zdQSRq+VfgLMX5a2rbpHdZmWO6pl
 KFt85DN/8TffVzOBlZ/lDJeCIxlN4Eo034AhTfDXfAMgNhYVPZ9c73+nFd/L40+gxG
 E644HWYXhN7mgeqRHP8EQuW8q67Q3kHX0ffOhOzBXS1VN99KwezjNqdohjFQ/f0oRn
 1TcbvI5fJx4/Vgu2uUY1xGMOTEVPfr1kIPYP614ETgUxFPuuNsqCSQGMXRVTipnBoh
 tetG4hsQ052+Q==
Message-ID: <sashiko-outbox-263393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] igb: keep the PHC time across a device reset
To: "Milena Olech" <milena.olech@intel.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261211121606.324921-1-milena.olech@intel.com>
References: <20261211121606.324921-1-milena.olech@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:34:28 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] igb: igb_ptp_gettimex_*() lack reset_lock, breaking reads and
  ADJ_SETOFFSET
- [Medium] igb: igb_ptp_adjfine_82576() defeats igb_ptp_hw_state_lost()
  after FLR
--

commit 62877658d12be66f84d5f963f35c7a42b2696e74
Author: Milena Olech <milena.olech@intel.com>

igb: keep the PHC time across a device reset

This commit saves the PHC time before hw->mac.ops.reset_hw() and restores it
in igb_ptp_reset() advanced by the elapsed boottime, while serializing
igb_reset() with PHC settime and adjtime callbacks via a new reset_lock mut=
ex.

> diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ether=
net/intel/igb/igb_ptp.c
> index b5adc1d1fe066..92d0b7a27b031 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ptp.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
> @@ -231,9 +231,12 @@ static int igb_ptp_adjtime_82576(struct ptp_clock_in=
fo *ptp, s64 delta)
>  					       ptp_caps);
>  	unsigned long flags;
> =20
> +	/* A reset restores the PHC time it saved, wait for it */
> +	mutex_lock(&igb->reset_lock);
>  	spin_lock_irqsave(&igb->tmreg_lock, flags);
>  	timecounter_adjtime(&igb->tc, delta);
>  	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
> +	mutex_unlock(&igb->reset_lock);
> =20
>  	return 0;
>  }
> @@ -245,6 +248,7 @@ static int igb_ptp_adjtime_i210(struct ptp_clock_info=
 *ptp, s64 delta)
>  	unsigned long flags;
>  	struct timespec64 now, then =3D ns_to_timespec64(delta);
> =20
> +	mutex_lock(&igb->reset_lock);
>  	spin_lock_irqsave(&igb->tmreg_lock, flags);
> =20
>  	igb_ptp_read_i210(igb, &now);
> @@ -252,6 +256,7 @@ static int igb_ptp_adjtime_i210(struct ptp_clock_info=
 *ptp, s64 delta)
>  	igb_ptp_write_i210(igb, (const struct timespec64 *)&now);
> =20
>  	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
> +	mutex_unlock(&igb->reset_lock);
> =20
>  	return 0;
>  }

[Severity: Medium]
Should igb_ptp_gettimex_82576(), igb_ptp_gettimex_82580(), and
igb_ptp_gettimex_i210() also take reset_lock?

Between hw->mac.ops.reset_hw() and igb_ptp_reset(), __igb_reset() holds
reset_lock while SYSTIM is cleared to 0, but does not hold tmreg_lock.  A
concurrent clock_adjtime(ADJ_SETOFFSET) calls ptp_clock_gettime() before
ops->adjtime() to validate the resulting time:

CPU0                              CPU1
igb_reset()
  mutex_lock(&reset_lock)
  hw->mac.ops.reset_hw()
    /* SYSTIM cleared to 0 */
                                  ptp_clock_adjtime(ADJ_SETOFFSET)
                                    igb_ptp_gettimex_i210()
                                      reads SYSTIM =3D=3D 0
                                    timespec64_valid_settod()
                                      <-- returns -EINVAL, step lost
  igb_ptp_reset()
  mutex_unlock(&reset_lock)

On I210/I211, any negative ADJ_SETOFFSET step during the reset fails with
-EINVAL before reaching igb_ptp_adjtime_i210().  Direct PHC reads in that
window also return epoch 0 on I210/I211, or wrap-corrupted
timecounter_cyc2time() values on 82576/82580/i350/i354.

Taking reset_lock before tmreg_lock (and before ptp_read_system_prets()) in
the igb_ptp_gettimex_*() callbacks would serialize readers against the reset
without widening the prets/postts measurement window.

[ ... ]

> +/* igb_ptp_reset() programs TIMINCA (82576) or TSIM, which a reset that =
the
> + * driver did not run, e.g. FLR or a global reset by another port, clears
> + * together with SYSTIM.
> + */
> +static bool igb_ptp_hw_state_lost(struct igb_adapter *adapter)
> +{
> +	struct e1000_hw *hw =3D &adapter->hw;
> +	u32 val;
> +
> +	if (hw->mac.type =3D=3D e1000_82576) {
> +		val =3D rd32(E1000_TIMINCA);
> +		return !val || val =3D=3D U32_MAX;
> +	}
> +
> +	val =3D rd32(E1000_TSIM);
> +	return val =3D=3D U32_MAX || !(val & TSYNC_INTERRUPTS);
> +}

[Severity: Medium]
Can igb_ptp_adjfine_82576() defeat this E1000_TIMINCA check after an extern=
al
reset on 82576?

igb_ptp_adjfine_82576() unconditionally writes INCPERIOD_82576 |
(incvalue & INCVALUE_82576_MASK) to E1000_TIMINCA without checking hardware
state or taking reset_lock.  Because INCPERIOD_82576 is BIT(24), the written
value is never 0 or U32_MAX.

After a PCI FLR (or in igb_io_slot_reset() between restoring hw->hw_addr and
calling igb_reset()), a frequency adjustment from ptp4l or phc2sys repopula=
tes
E1000_TIMINCA while SYSTIM remains 0.  When igb_ptp_save_time() then runs,
igb_ptp_hw_state_lost() returns false and timecounter_read() computes an
unsigned wraparound delta against the pre-reset tc.cycle_last, jumping the
restored PHC time forward by up to ~9.77 hours instead of falling back to
ktime_get_real_ns().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211121606.3249=
21-1-milena.olech@intel.com?part=3D1
