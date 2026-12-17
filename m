Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E44606A682
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uMqMQrwc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCsv/dEM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55AA260AE3;
	Thu, 17 Dec 2026 10:24:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3rvEa4-WcgR; Thu, 17 Dec 2026 10:24:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65F7460EAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503046;
	b=L9P3jbZT+yX+RKEUbRaydj6qwgpfd3svCKQEFWZmIz9SmVD5yAzFlZYi/aZlQdTB/xtP
	 n1CppKSHJy8z5asP5FZBiwBXAX+ed04yqQV1kfQng8d47rQZcYnT11M2KqogfHfy33BVK
	 1ND+9Fg/zxfrijQcnUwEwVOwLD3eRbVgCpD+oYPKbIvJarwGi5YnUAQp/OVycrLbe7ezp
	 WGrmt+e+yA2SxJU1RaM82LtFhUCItDWIa9Ojqj0DtzfTabkUQLoiKyMQd6u7YYePpjnCu
	 JbdjEFfSl8NShRVFg7IlJfwv+wOxkKcfXfB6iTEo0zG4rzunhUSLPrnqzPXr6Kzqckw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=3TiK5lQxnnQGWYhrlwYdxpkCu2D5RJyXR0OyYjvrQqk=;
	b=PmKdE+AQQnGmYBtDX15DFpT1eAfxfR3YOTP3YK2sFHU9OrzVXylaSC7/I8xwLtV3bFoa
	 A6GGyafYcLUPgf21djDCHxj33I48RHgoi/gPbtF9sEyrv8iMmSZ7qKDBPdkOsAKphIcfq
	 ijop4EBYlJPlUFz+bZkuOlGESq9VquyKzzuLLpFgbQFC1+uisv4Dg+TFlgMiQDVzQR99v
	 ttEo++MHX8dKxKL8UyGeEBfX4BJOiO5Mj9jbAK5Td026rer3QN267eLZG0nW7kHbZA6On
	 PwSKPub1A+ngWzPdLj+hKzBXLJ/tzTmXv/LqndimHzjjRJRR/C3xEnmaiqTKniNvG3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bCsv/dEM";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503046;
	bh=3TiK5lQxnnQGWYhrlwYdxpkCu2D5RJyXR0OyYjvrQqk=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=uMqMQrwcU/wo9uSzmD6P9RT97Z7B61hrx8RiOqrK88Pf0Z+jnGt+dJJ73E0cd06om
	 LwDUcLmgG8OtvvrlTyQ1BCjUEhiQwroN76SHv7eeymM6NGY+njOESuEShn4mvBHsc5
	 Dih8ALhI6RvUTS+kgxKQCaueFwgyBBqK9B7fgDwI93pSj+3OUARuP1bmsemwUw7uUv
	 EcYVyriab14nEVsmPJsA9RnnKfq6UM5t17ESfPQL/TIDKZ73NJE91bbXX8lZ6NmcgK
	 BbpbpZsiFkzMaQQud+KmNGa+tvQOnz40A+WrO0QJY8oN33nQSNYIr+1MZFa+GP4+Al
	 Z9VZfBGbR30Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65F7460EAA;
	Thu, 17 Dec 2026 10:24:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 44CA7111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 370CC60EAA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fyhLekYrqg9J for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CEA6660ED7
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bCsv/dEM
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CEA6660ED7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7BE041B40;
 Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B971F00936;
 Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503039;
 bh=3TiK5lQxnnQGWYhrlwYdxpkCu2D5RJyXR0OyYjvrQqk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bCsv/dEMJCakgEOyf+k5gMswH0zEfjOhpSjl0MqpVnJ2wchT5EsrVOwqMZIA6R/Pl
 AhH0ZYjCUJ7L7hhQT4h53nOWMfQ2rGBWgoStY2sycqn9ZS+5b8dVMGb5mEOchuG03Y
 Dn646ynHXoyyK9cjLCoaGWCO+s47QQygBbgOJFfKIWw/RQ7Pcsn0uSeer2NlRUl8Jw
 24y8gtDatdhNYGh3G42mct1FG7t7NQRW/UthGijZTJhcd0kRzVazvVmXmFxukOFfsx
 UuNQKzUFSF97RtsgKv7KpuiTCx6pjtoEuSsvuLv/k4YgpPcHHrBBzQSaN/BlNDHrpM
 H1oI+m9AfGWMA==
Message-ID: <sashiko-outbox-275029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 11/14] idpf: psp: add support for psp tx key
 deletion
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-12-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-12-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:23:59 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] idpf: psp: idpf_psp_queue_delete() skips deletes without
  VF/shutdown reset
- [Low] idpf: missing release/acquire ordering for lazily initialized
  psp->del_lock
--

commit 1402c21687d6ba37edce73e9852c2cb929f46fb7
Author: Stan Iliev <stani@google.com>

idpf: psp: add support for psp tx key deletion

This commit adds VIRTCHNL2_OP_PSP_DELETE_KEYS support, a TX key delete
queue populated by idpf_psp_queue_delete(), and batched deletion with retry
and late-reply handling in idpf_send_delete_psp_keys().

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 59a3e45b07cc4..ba7e1dc567c6d 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -100,6 +100,21 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  		return;
>  	}
> =20
> +	/* Initialized the first time PSP is negotiated */
> +	if (!psp->initialized) {
> +		spin_lock_init(&psp->del_lock);
> +		INIT_LIST_HEAD(&psp->del_list);
> +		psp->initialized =3D true;
> +	}
> +
> +	/* Under del_lock: a late deletion reply may be handled meanwhile */
> +	spin_lock_bh(&psp->del_lock);
> +	psp->del_in_flight =3D false;
> +	psp->del_late =3D 0;
> +	atomic_set(&psp->keys_removed, 0);
> +	atomic_set(&psp->keys_lost, 0);
> +	spin_unlock_bh(&psp->del_lock);
> +
>  	/* The next PSP device starts at generation 0, the master keys of the
>  	 * CP are learned again
>  	 */
> @@ -111,6 +126,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
> =20
>  	/* The counters cover the time since the core init */
>  	atomic_set(&psp->keys_allocated, 0);
> +	atomic_set(&psp->del_retries, 0);
> =20
>  	WRITE_ONCE(psp->enabled, true);
>  }

[Severity: Low]
Can idpf_psp_recv_late_reply() acquire psp->del_lock before its
initialization is visible on weakly-ordered architectures?

idpf_vc_core_init() queues adapter->mbx_task before calling
idpf_psp_init().  A delayed VIRTCHNL2_OP_PSP_DELETE_KEYS reply (for
example, surviving a VF unload/reload) can run idpf_psp_recv_late_reply()
concurrently with the first idpf_psp_init():

CPU0                              CPU1
idpf_vc_core_init()
  queue_delayed_work(mbx_task)
  idpf_psp_init()
    spin_lock_init(&psp->del_lock)
    WRITE_ONCE(psp->enabled, true)
                                  idpf_mbx_task()
                                    ...
                                    idpf_psp_recv_late_reply()
                                      READ_ONCE(psp->enabled) // true
                                      spin_lock_bh(&psp->del_lock)
                                        <-- uninitialized lock metadata

The spin_lock_bh()/spin_unlock_bh() pair in idpf_psp_init() is not a full
barrier for accesses outside the critical section, and both psp->enabled
accesses are relaxed.  CPU1 can observe psp->enabled =3D=3D true while
speculative metadata loads in spin_lock_bh() see zeroed lock->magic or
lock->dep_map, triggering SPIN_BUG_ON or lockdep splats.

Initializing psp->del_lock and psp->del_list once in idpf_probe() before
starting workqueues, or pairing smp_store_release() with smp_load_acquire()
on psp->enabled, would avoid this.

[ ... ]

> @@ -166,6 +184,32 @@ void idpf_psp_tx_key_put(struct idpf_psp_tx_key *key)
>  	kref_put(&key->ref, idpf_psp_tx_key_free);
>  }
> =20
> +/**
> + * idpf_psp_queue_delete - Queue the deletion of the SA index of a TX key
> + * @adapter: private data struct
> + * @key: the TX key, whose hw_idx is the SA index to delete
> + *
> + * The deletion requests are sent by the PSP work, which releases the
> + * reference taken on @key once the SA index was deleted, see
> + * idpf_send_delete_psp_keys(). No deletion is queued during a reset or
> + * remove: the SADB is flushed by the reset, and by the function reset on
> + * remove.
> + */
> +void idpf_psp_queue_delete(struct idpf_adapter *adapter,
> +			   struct idpf_psp_tx_key *key)
> +{
> +	struct idpf_adapter_psp *psp =3D &adapter->psp;
> +
> +	if (idpf_is_reset_in_prog(adapter) ||
> +	    test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
> +		return;

[Severity: Medium]
Can skipping TX key deletion when IDPF_REMOVE_IN_PROG is set leak hardware
SADB entries on VF removal or device shutdown?

The comment relies on a function reset on remove to flush the SADB, but
idpf_vf_trigger_reset() skips sending VIRTCHNL2_OP_RESET_VF when
IDPF_REMOVE_IN_PROG is set, and also on reload when trig_cause is
IDPF_HR_DRV_LOAD.  Similarly, idpf_shutdown() sets IDPF_REMOVE_IN_PROG
without calling trigger_reset() for either PF or VF, and only enters
PCI_D3hot on SYSTEM_POWER_OFF (not on reboot or kexec).

Unless the control plane independently flushes the SADB on vport
destruction, active TX SA entries are not deleted and remain resident in
hardware across VF unbind/reload or kexec.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D11
